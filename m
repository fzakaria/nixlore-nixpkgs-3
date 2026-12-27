From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.kernelModuleHook: init
Date: Sun, 27 Dec 2026 02:07:46 +0000
Message-ID: <577224.c8109453650@nixpkgs.nixlore.dev>
In-Reply-To: <577224@nixpkgs.nixlore.dev>
References: <577224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577224#issuecomment-8109453650
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 It's not clear to me if this hook is actually correct or not, if we want to match what DKMS does (which I think we do). DKMS will use the package's own make system if the package says to do so, after setting certain variables. It's not clear to me if we want this hook to respect the same thing, or if this hook should be perceived as the thing to do when the package does not have its own make system.
