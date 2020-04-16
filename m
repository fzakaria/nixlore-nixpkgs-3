From: "mhussaincov" <mhussaincov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Accessibility: blind user unable to install nixos
Date: Thu, 16 Apr 2020 16:03:56 +0000
Message-ID: <30760.c614744068@nixpkgs.nixlore.dev>
In-Reply-To: <30760@nixpkgs.nixlore.dev>
References: <30760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30760#issuecomment-614744068
X-GitHub-Login: mhussaincov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arr,
indeed!
installing espeakup along with it's friend espeak would work i think,
speech-dispatcher encluded.

On 16/04/2020, Linus Heckemann <notifications@github.com> wrote:
> Hi Majid, thanks for your input! We don't have a menu-driven installer, it's
> mostly a matter of:
>
> 1. Setting up partitions and mounting them manually
> 2. generating a `hardware-configuration.nix` file (this is done by running
> `nixos-generate-config`)
> 3. Adjusting the template configuration file (written in the nix language)
> to your liking
> 4. Running `nixos-install`
>
> It's all still a relatively manual procedure and will go at least partly
> through the terminal, regardless of whether the minimal or graphical iso is
> used. The main difference I can think of is that the graphical one allows
> using a graphical partition editor like gparted and graphical text editor
> like gedit. I think in that respect console-based installation might work
> better? Of course, we'd need to go beyond just getting the installation
> working and make sure the installed OS is usable without vision as well. I
> don't really have any experience with accessibility in general
> unfortunately, but maybe getting a screenreader on the consoles (and the
> option in the example configuration for installation) would be a good first
> step?
>
> --
> You are receiving this because you commented.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/30760#issuecomment-614725423

--
kind regards,
Majid Hussain
