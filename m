From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 242 -> 243
Date: Wed, 04 Sep 2019 09:42:44 +0000
Message-ID: <68096.c527826574@nixpkgs.nixlore.dev>
In-Reply-To: <68096@nixpkgs.nixlore.dev>
References: <68096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68096#issuecomment-527826574
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few things we will have to change:

        * systemd now defaults to the "unified" cgroup hierarchy setup during
          build-time, i.e. -Ddefault-hierarchy=unified is now the build-time
          default. Previously, -Ddefault-hierarchy=hybrid was the default. This
          change reflects the fact that cgroupsv2 support has matured
          substantially in both systemd and in the kernel, and is clearly the
          way forward. Downstream production distributions might want to
          continue to use -Ddefault-hierarchy=hybrid (or even =legacy) for
          their builds as unfortunately the popular container managers have not
          caught up with the kernel API changes.

We will have to set this build flag, otherwise things like `docker` and `kubernetes` will not work anymore. It is going to take quite a bit more time before `docker` actually moves to cgroupsv2.  Fedora 31 has dropped `cgroupsv1` support and has some information about their migration here https://fedoraproject.org/wiki/Changes/CGroupsV2 and here https://github.com/opencontainers/runc/issues/654#issuecomment-524647286 
I think we're better of to support `cgroupsv1` for a bit longer as I think dropping `docker` is a change people will not like.  Lets see how this pans out for Fedora Rawhide first ;)

        * Man pages are not built by default anymore (html pages were already
          disabled by default), to make development builds quicker. When
          building systemd for a full installation with documentation, meson
          should be called with -Dman=true and/or -Dhtml=true as appropriate.
          The default was changed based on the assumption that quick one-off or
          repeated development builds are much more common than full optimized
          builds for installation, and people need to pass various other
          options to when doing "proper" builds anyway, so the gain from making
          development builds quicker is bigger than the one time disruption for
          packagers.

I'm not sure if this is an issue, but we should stack generating man pages isn't broken


        * When a [Match] section in .link or .network file is empty (contains
          no match patterns), a warning will be emitted. Please add any "match
          all" pattern instead, e.g. OriginalName=* or Name=* in case all
          interfaces should really be matched.

This will cause issues for us.  We currently generate empty `[Match]` statements when `useNetworkd=true`. See https://github.com/NixOS/nixpkgs/issues/18962
