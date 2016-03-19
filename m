From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matplotlib: declare missing runtime packages
Date: Sat, 19 Mar 2016 21:41:51 +0000
Message-ID: <13939.c198788461@nixpkgs.nixlore.dev>
In-Reply-To: <13939@nixpkgs.nixlore.dev>
References: <13939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13939#issuecomment-198788461
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a huge limitation if I have to rebuild and restart the server every time

You will have to rebuild your environment and restart your server when you change the packages it depends on.

> what if I need to use data the process have created in memory, depending on what I do, saving that takes effort. 

But why would you want to change the set of packages after it created data? You don't know on forehand which packages you need?

> Another concern, rebuilding services in nixos requires you to have root access.

Indeed. Therefore, why do you want to use this as a NixOS module, when you plan to change the environment constantly?

From what you told me it makes far more sense to write a `shell.nix` describing your environment, and run the notebook server from there.
