From: "mpoquet" <mpoquet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] simgrid: 3.21 -> 3.22.2
Date: Thu, 16 May 2019 11:17:04 +0000
Message-ID: <61462.c493026093@nixpkgs.nixlore.dev>
In-Reply-To: <61462@nixpkgs.nixlore.dev>
References: <61462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61462#issuecomment-493026093
X-GitHub-Login: mpoquet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse SimGrid integration tests execute the [tesh](https://framagit.org/simgrid/simgrid/blob/v3.22.2/tools/tesh/tesh.py) SimGrid internal script, that runs a process and checks whether its output is the expected one. The Python dependency comes from tesh.

The python binding is experimental in SimGrid-3.22.2 — I'm part of the SimGrid dev team btw.
I tried to support the python binding in this package by adding the `pybind11` dependency ([patch](https://pastebin.com/FLJWNZTr)), but a pybind11 test seems to fail in this case ([log](https://pastebin.com/bcWyvnb7)).

Additionally, explicitly setting `-Denable_python=off` still issues a warning due to [a SimGrid CMake issue](https://framagit.org/simgrid/simgrid/issues/15), so it just replaces a warning by another :(.
