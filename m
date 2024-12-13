From: "bramd" <bramd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Accessibility: blind user unable to install nixos
Date: Fri, 13 Dec 2024 19:51:16 +0000
Message-ID: <30760.c2542183783@nixpkgs.nixlore.dev>
In-Reply-To: <30760@nixpkgs.nixlore.dev>
References: <30760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30760#issuecomment-2542183783
X-GitHub-Login: bramd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RastislavKish How did you start Orca in the installer? Until now I only used NixOS on servers in text mode and was trying to launch a virtual machine with a GUI for a change.

@samueldr Until now we only discussed speech solutions. For local text consoles, enabling BRLTTY is also a great help for users of braille displays. I contributed a configuration option to do so in the past [services.brltty.enable](https://search.nixos.org/options?channel=24.11&show=services.brltty.enable&from=0&size=50&sort=relevance&type=packages&query=brltty). Enabling this should autodetect most USB braille displays and start a BRLTTY instance accordingly. BRLTTY and Orca also can work together to get braille in the GUI, but I did never test this in NixOS.
