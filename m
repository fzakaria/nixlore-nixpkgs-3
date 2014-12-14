From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build master on NixOS
Date: Sun, 14 Dec 2014 23:20:42 +0000
Message-ID: <5335.c66935141@nixpkgs.nixlore.dev>
In-Reply-To: <5335@nixpkgs.nixlore.dev>
References: <5335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5335#issuecomment-66935141
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I mentioned, all network access, including DNS resolution, works fine
except when nix is trying to build packages. Maybe the nix build is trying
to use a something other than the system resolv.conf for resolution?
On Dec 14, 2014 4:08 PM, "Jaka Hudoklin" notifications@github.com wrote:

> Are you having /etc/resolv.conf with correct nameservers set?
> On Dec 15, 2014 12:05 AM, "Jaka Hudoklin" jakahudoklin@gmail.com wrote:
> 
> > Are you sure you are not having networking problems, looks like no files
> > could be downloaded?
> > On Dec 14, 2014 10:15 PM, "Richard Wallace" notifications@github.com
> > wrote:
> > 
> > > I've been trying to build the latest master on Arch Linux, without much
> > > success. It seems like, during the build, the network becomes
> > > inaccessible
> > > and the source cannot be downloaded.
> > > 
> > > To build I am trying to run
> > > 
> > > nix-shell -p haskellPackages.ghc -I nixpkgs=nixpkgs/upstream --option
> > > use-binary-caches false
> > > 
> > > and get this output http://pastebin.com/5CWBGKJB. nixpkgs/upstream
> > > is
> > > a clean clone of NixOS/nixpkgs master. I'm able to access the network
> > > from
> > > the shell both before and after, so it's not a network problem.
> > > 
> > > —
> > > Reply to this email directly or view it on GitHub
> > > https://github.com/NixOS/nixpkgs/issues/5335.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5335#issuecomment-66934670.
