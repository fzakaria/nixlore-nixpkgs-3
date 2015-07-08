From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nearly all tests: added meta section
Date: Wed, 08 Jul 2015 01:45:58 +0000
Message-ID: <8163.c119396417@nixpkgs.nixlore.dev>
In-Reply-To: <8163@nixpkgs.nixlore.dev>
References: <8163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8163#issuecomment-119396417
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig
two questions related to the installer.nix tests and respective maintainers:

# question 1

when i'm not using your patch i see these **meta = { position = ....** stuff

note: this is also true for the normal tests.

<pre>
nix-instantiate -I nixpkgs=$NIXPKGS --eval release.nix -A tests.installer.lvm.x86_64-linux
{
  drvPath = "/nix/store/sbmilq7d2xw79hx93xww6k4v3yj0rrks-vm-test-run-installer-lvm.drv";
  meta = {
    position = "/home/joachim/Desktop/projects/nixos/nixpkgs/nixos/lib/testing.nix:40";
   };
  name = "vm-test-run-installer-lvm";
  out = {
    drvPath = "/nix/store/sbmilq7d2xw79hx93xww6k4v3yj0rrks-vm-test-run-installer-lvm.drv";
    meta = {
      position = "/home/joachim/Desktop/projects/nixos/nixpkgs/nixos/lib/testing.nix:40";
    };
    name = "vm-test-run-installer-lvm";
    out = <CYCLE>;
    outPath = "/nix/store/nckn1z351sxdrjgs7p9dqh3q3cs4gfdq-vm-test-run-installer-lvm";
    outputName = "out";
    outputs = [ "out" ];
    system = "x86_64-linux";
    type = "derivation";
  };
  outPath = "/nix/store/nckn1z351sxdrjgs7p9dqh3q3cs4gfdq-vm-test-run-installer-lvm";
  outputName = "out";
  outputs = [ "out" ];
  system = "x86_64-linux";
  type = "derivation";
}
</pre>

now if i'm using your patch it will remove the **position="..."** thingy. do you think this is an issue?

<pre>
nix-instantiate -I nixpkgs=$NIXPKGS --eval release.nix -A tests.installer.lvm.x86_64-linux
{
  drvPath = "/nix/store/viwqjjfd96z9ik4hpqa2dimfsksxs41z-vm-test-run-installer-lvm.drv";
  meta = {
    maintainers = [ "Eelco Dolstra <eelco.dolstra@logicblox.com>" "Florian Friesdorf <flo@chaoflow.net>" "Ricardo M. Correia <rcorreia@wizy.org>" ];
  };
  name = "vm-test-run-installer-lvm";
  out = {
    drvPath = "/nix/store/viwqjjfd96z9ik4hpqa2dimfsksxs41z-vm-test-run-installer-lvm.drv";
    meta = {
      maintainers = [ "Eelco Dolstra <eelco.dolstra@logicblox.com>" "Florian Friesdorf <flo@chaoflow.net>" "Ricardo M. Correia <rcorreia@wizy.org>" ];
    };
    name = "vm-test-run-installer-lvm";
    out = <CYCLE>;
    outPath = "/nix/store/hzmdpp2jicpvfzmn89fqsj50r7ap81jk-vm-test-run-installer-lvm";
    outputName = "out";
    outputs = [ "out" ];
    system = "x86_64-linux";
    type = "derivation";
  };
  outPath = "/nix/store/hzmdpp2jicpvfzmn89fqsj50r7ap81jk-vm-test-run-installer-lvm";
  outputName = "out";
  outputs = [ "out" ];
  system = "x86_64-linux";
  type = "derivation";
}
</pre>

do you think supressing **position** is a problem?

# question 2

do you know if it is a problem to call relase.nix attributes like this:

<pre>
  tests.installer.lvm = forAllSystems (system: hydraJob (import tests/installer.nix { inherit system; }).lvm);
</pre>

instead of

<pre>
  tests.installer.lvm = forAllSystems (system: hydraJob (import tests/installer.nix { inherit system; }).lvm.test);
</pre>

note: i've basically removed the .test at the end. the difference is that calling without the .test makes meta possible easily:

<pre>
  # Create two physical LVM partitions combined into one volume group
  # that contains the logical swap and root partitions.
  lvm = makeInstallerTest "lvm"
    {
      meta = with pkgs.stdenv.lib.maintainers; {
    maintainers = [ qknight ];
      };
      createPartitions =
        ''
          $machine->succeed(
              "parted /dev/vda mklabel msdos",
              "parted /dev/vda -- mkpart primary 1M 2048M", # PV1
              "parted /dev/vda -- set 1 lvm on",
              "parted /dev/vda -- mkpart primary 2048M -1s", # PV2
              "parted /dev/vda -- set 2 lvm on",
              "udevadm settle",
              "pvcreate /dev/vda1 /dev/vda2",
              "vgcreate MyVolGroup /dev/vda1 /dev/vda2",
              "lvcreate --size 1G --name swap MyVolGroup",
              "lvcreate --size 2G --name nixos MyVolGroup",
              "mkswap -f /dev/MyVolGroup/swap -L swap",
              "swapon -L swap",
              "mkfs.xfs -L nixos /dev/MyVolGroup/nixos",
              "mount LABEL=nixos /mnt",
          );
        '';
    };
</pre>

the code above requires this modification:

<pre>
  makeInstallerTest = name:
    { createPartitions, preBootCommands ? "", extraConfig ? ""
    , testChannel ? false, grubVersion ? 2, grubDevice ? "/dev/vda"
    , grubIdentifier ? "uuid", enableOCR ? false, meta ? {}
    }:
    makeTest {
</pre>

i'm not yet sure how to handle the rebuildCD case, as i wasn't able to pass the meta from there. i absolutely don't understand why that does not work.

## global maintainers

if we want to have a global set of maintainers, this could be a solution:

<pre>
  makeInstallerTest = name:
    { createPartitions, preBootCommands ? "", extraConfig ? ""
    , testChannel ? false, grubVersion ? 2, grubDevice ? "/dev/vda"
    , grubIdentifier ? "uuid", enableOCR ? false
    }:
    makeTest {
      inherit iso;
      name = "installer-" + name;
      inherit meta;
      meta = with pkgs.stdenv.lib.maintainers; {
    maintainers = [ eelco ];
      };
      nodes = if testChannel then { inherit webserver; } else { };
      inherit enableOCR;
      testScript = testScriptFun {
        inherit createPartitions preBootCommands testChannel grubVersion
                grubDevice grubIdentifier extraConfig;
      };
    };
</pre>

how should i solve this?
