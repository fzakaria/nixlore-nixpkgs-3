From: "Azulinho" <Azulinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Sat, 07 May 2016 11:28:29 +0000
Message-ID: <9250.c217630034@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-217630034
X-GitHub-Login: Azulinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using nix to deploy services on Linux distros that don't provide
packages for those services.

example below is for apache mesos through nix, I deploy this to a suse12
box.
nix packages are installed by the user nix and I then add systemd startup
services to execute them.

https://github.com/Azulinho/ci_on_mesos_on_centos7/blob/ansibling_it/roles/nix-mesos-master/tasks/main.yaml

it would be great to be able to have the ability to run those services
directly through nix.
On 7 May 2016 11:50, "Profpatsch" notifications@github.com wrote:

Currently, I use a tool called super-user-spark (also in nixpkgs) to manage
my dotfiles. It has a lot in common with other simple link-based tools for
dotfile management, but what I love about it is its very simple syntax. By
default, it won't overwrite files that already exist, and it can use
hardlinks as well as symlinks.
One thing I'm thinking about is maybe having nixup use SUS

There is an “official” GNU tool that does something similar, it’s called
stow https://www.gnu.org/software/stow/stow.html.

—
You are receiving this because you commented.
Reply to this email directly or view it on GitHub
https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-217628399
