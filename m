From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arangodb: Add arangodb as a NixOS service
Date: Thu, 10 May 2018 14:05:36 +0000
Message-ID: <40167.r118921619@nixpkgs.nixlore.dev>
In-Reply-To: <40167@nixpkgs.nixlore.dev>
References: <40167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40167#pullrequestreview-118921619
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But if I remove it, I don't have access to arangosh and else by default.

Correct.

NixOS service modules are only responsible for setting up systemd units. They don't need to install packages into the user environment (which is what `environment.systemPackages = [ pkgs.arangodb ];` does) in order to perform this function.

If users want access to the arangosh administration utilities (such as `arangosh`) then they should add the package to the user environment, just like they would any other package.

This maintains separation of concerns: services create systemd units and user environments set up `$PATH` to make executables available to users.
