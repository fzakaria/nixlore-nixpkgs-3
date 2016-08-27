From: "rlupton20" <rlupton20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerized Haskell app crashes: getProtocolByName: does not exist (no such protocol name: udp)
Date: Sat, 27 Aug 2016 15:03:02 +0000
Message-ID: <18038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18038
X-GitHub-Login: rlupton20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the basic example of a distributed program using Cloud Haskell (distributed-process), and tried to test it using nix to cook a docker image and then use multiple containers to simulate a network of machines.

However, when I try to run the app inside a docker container (using docker-compose) I get errors in each of the containers, e.g.:
```
node_1 | node-exe: getProtocolByName: does not exist (no such protocol name: udp)
```
The executable runs fine outside of a container. I'm assuming the nix container is lacking some functionality here.

`image.nix` file describing the container image:
```
{ pkgs ? import <nixpkgs> {} , node }:

with pkgs;
dockerTools.buildImage {
  name = "node-container";
  # Don't use another image a base, just build
  # what is necessary to run
  runAsRoot = ''
    #!${stdenv.shell}
    ${dockerTools.shadowSetup}
    mkdir /data
  '';
  contents = [ node ];

  config = {
    Cmd = [ "node-exe" "slave" "0.0.0.0" "5000" ];
    WorkingDir = "/data";
    };
}
```
Haskell code:
```
module Main where

import System.Environment (getArgs)
import Control.Distributed.Process
import Control.Distributed.Process.Node (initRemoteTable)
import Control.Distributed.Process.Backend.SimpleLocalnet

import System.IO (hPutStrLn, stderr)

master :: Backend -> [NodeId] -> Process ()
master backend slaves = do
  -- log list of slaves to stderr
  liftIO . hPutStrLn stderr  $ "MASTER :: Found slaves: " ++ show slaves
  -- Terminate all the slaves
  terminateAllSlaves backend


main :: IO ()
main = do
  args <- getArgs

  case args of
    ["master", host, port] -> do
      backend <- initializeBackend host port initRemoteTable
      startMaster backend (master backend)
    ["slave", host, port] -> do
      backend <- initializeBackend host port initRemoteTable
      startSlave backend
```
As a separate and related issue, there doesn't seem to be any documentation of dockerTools.
## Technical details
- System: nixos 16.03
- Nix version: 1.11.2
- Nixpkgs version: "16.03.1242.c5cbda2"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18038
