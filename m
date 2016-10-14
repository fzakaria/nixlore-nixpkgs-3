From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homeassistant: [WIP] init at 0.30.2
Date: Fri, 14 Oct 2016 11:44:58 +0000
Message-ID: <19508.c253777991@nixpkgs.nixlore.dev>
In-Reply-To: <19508@nixpkgs.nixlore.dev>
References: <19508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19508#issuecomment-253777991
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1) Package the bare minimum (ie the server without any modules and its requirements). Then let it download via PIP as it launches. 

This won't work because it cannot write in the store. You would have to specify another directory to install the modules, however, the Nix Python won't be able to find those modules.

I suggest for now that you create a new repo in which you define the module, and where you create the expressions with `pypi2nix`. If one wants to use `homeassistant`, they can clone the repo, and import it. There are other modules like that, e.g. [musnix](https://github.com/musnix/musnix). This saves you a lot of time, while keeping it fairly straightforward for others to use your module. Not everything needs to be in Nixpkgs.
