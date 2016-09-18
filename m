From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docker: 1.10.3 -> 1.12.1
Date: Sun, 18 Sep 2016 17:13:03 +0000
Message-ID: <18481.c247860259@nixpkgs.nixlore.dev>
In-Reply-To: <18481@nixpkgs.nixlore.dev>
References: <18481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18481#issuecomment-247860259
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, please someone cherry pick to 16.09 and also please at the same time
new docker compose.
On Sep 18, 2016 7:11 PM, "Jaka Hudoklin" jakahudoklin@gmail.com wrote:

> As far as I know yes, since nix scans all files for files referencing nix
> store. The same we do for go packages, but if it's not needed please let me
> know.
> On Sep 18, 2016 6:20 PM, "zimbatm" notifications@github.com wrote:
> 
> > ## _@zimbatm_ commented on this pull request.
> > 
> > In pkgs/applications/virtualization/containerd/default.nix
> > https://github.com/NixOS/nixpkgs/pull/18481#pullrequestreview-478120:
> > 
> > > +
> > > -  buildInputs = [ go ];
> > >   +
> > > -  preBuild = ''
> > > -    ln -s $(pwd) vendor/src/github.com/docker/containerd
> > > -  '';
> > >   +
> > > -  installPhase = ''
> > > -    mkdir -p $out/bin
> > > -    cp bin/\* $out/bin
> > > -  '';
> > >   +
> > > -  preFixup = ''
> > > -    # remove references to go compiler
> > > -    while read file; do
> > > -      sed -ri "s,${go},$(echo "${go}" | sed "s,$NIX_STORE/[^-]*,$NIX_STORE/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee,"),g" $file
> > 
> > Is that still necessary when moving the buildInputs to nativeBuildInputs?
> > 
> > —
> > You are receiving this because you were mentioned.
> > Reply to this email directly, view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/18481#pullrequestreview-478120,
> > or mute the thread
> > https://github.com/notifications/unsubscribe-auth/AAjvSynRF6wH8dCzY-hlHPiiurbkrPisks5qrWS9gaJpZM4J5shQ
> > .
