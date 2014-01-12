From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add kippo SSH honeypot service.
Date: Sun, 12 Jan 2014 16:59:45 +0000
Message-ID: <1407.c32127073@nixpkgs.nixlore.dev>
In-Reply-To: <1407@nixpkgs.nixlore.dev>
References: <1407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1407#issuecomment-32127073
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take care, systemd-nspawn containers that nixos uses are not secure, they
should be used only for sepparation. Not just because /nix/store is shared
betwene containers, also because there's possibility for user to escape
such container. The only secure containers currently integrated in nixos
are libvirt lxc with user namespace enabled(
https://nixos.org/wiki/NixOS_and_libvirt), but are not yet integrated the
same way as systemd-nspawn. The last time i tried to enable user namespaces
in libvirt with nixos it didn't work, but it might just work if you only
start kippo in libvirt lxc container(and not the whole nixos). Also a copy
of /nix/store closure for kippo is advised.

On Sun, Jan 12, 2014 at 5:48 PM, tomberek notifications@github.com wrote:

> Thanks. That looks interesting
> I'll try to configure that, add some documentation as well.
>
> Yes, /etc/kippo.cfg is created by environment.etc
> On Jan 12, 2014 11:41 AM, "Jaka Hudoklin" notifications@github.com
> wrote:
>
> > Nixos support lightweight containers
> >
> > https://github.com/NixOS/nixpkgs/commit/9ee30cd9b51c46cea7193993d006bb4301588001.
> >
> > I think it's up to a user to confine services. Also use envionemnt.etc
> > to
> > put config to /etc(nixos manages /etc) and don't patch all the paths.
> >
> > On Sun, Jan 12, 2014 at 5:29 PM, tomberek notifications@github.com
> > wrote:
> >
> > > From the author;
> > >
> > > '''
> > > Indeed, specifying kippo.cfg as an argument would be nice. For now,
> > > however, a packaged version of kippo could just change the config
> > > location in kippo/core/config.py.
> > >
> > > All other paths should be editable in the .cfg file for easy
> > > packaging.
> > >
> > > As for easy_install.. I haven't really setup easy_install myself, and
> > > have no idea so far how a twisted application (along with all the
> > > data) should be organized for that.
> > > '''
> > > That is what I have attempted to do.
> > >
> > > He also states;
> > > '''
> > > These days I consider kippo something that should not be "installed"
> > > or even largely distributed, since it's a very special user case - and
> > > should only be used by someone who knows network security well.
> > > '''
> > > There is no upstream patch being worked on at this time to simplify
> > > the
> > > configuration.
> > >
> > > I will mark this as experimental.
> > >
> > > @peti I could not figure out how to pass the paths at build time so
> > > for
> > > now
> > > they are on defaults. The need for that is because of a lack of
> > > support
> > > for
> > > run time path configuration that the author will not fix.
> > >
> > > For a more complicated question: how can I change the service so this
> > > is
> > > run inside of a virtual machine? I would imagine create a vm with
> > > build-vm
> > > and running kippo inside it would be mich safer.
> > >
> > > —
> > > Reply to this email directly or view it on GitHub.
> > >
> > > —
> > > Reply to this email directly or view it on GitHub<
> > > https://github.com/NixOS/nixpkgs/pull/1407#issuecomment-32126332>
> > > .
> >
> > —
> > Reply to this email directly or view it on GitHub<
> > https://github.com/NixOS/nixpkgs/pull/1407#issuecomment-32126611>
> > .
>
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1407#issuecomment-32126805
> .
