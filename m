From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kate fails to start unless QT_QPA_PLATFORM_PLUGIN_PATH is set
Date: Fri, 25 May 2018 14:28:05 +0000
Message-ID: <41026.c392075441@nixpkgs.nixlore.dev>
In-Reply-To: <41026@nixpkgs.nixlore.dev>
References: <41026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41026#issuecomment-392075441
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, that would be an issue. My comment is meant only from the perspective of "what do I need to do to make my program start?". To reframe it to be clear:

If you have a Qt program that won't start from platform plugin load failure when you `nix-shell` it, your three options are:

1.    Install in `environment.systemPackages`.
1.    Set `QT_QPA_PLATFORM_PLUGIN_PATH`.
1.   Install in your profile with `nix-env`.
