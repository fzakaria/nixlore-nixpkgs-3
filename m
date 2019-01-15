From: "Amar1729" <Amar1729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ack` installs, but reports "use: command not found"
Date: Tue, 15 Jan 2019 22:04:49 +0000
Message-ID: <47302.c454569490@nixpkgs.nixlore.dev>
In-Reply-To: <47302@nixpkgs.nixlore.dev>
References: <47302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47302#issuecomment-454569490
X-GitHub-Login: Amar1729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it's a problem with shebang handling on Darwin.

```
$ nix-info -m
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(paula1): `"nixpkgs-19.03pre155263.20c4986c4dd"`
 - nixpkgs: `/Users/paula1/.nix-defexpr/channels/nixpkgs`
```

This is the nix shebang for `ack` (spaces replaced with newlines for readability):
```
#!/nix/store/c5a3d01x5n14f97hr2ni45z39cbqm6hk-perl-5.28.0/bin/perl
-I/nix/store/c5a3d01x5n14f97hr2ni45z39cbqm6hk-perl-5.28.0/lib/perl5/site_perl
-I/nix/store/3fkxk27px7ajvf6akrfna3kmsnf34hv7-perl5.28.0-File-Next-1.16/lib/perl5/site_perl
-I/nix/store/c5a3d01x5n14f97hr2ni45z39cbqm6hk-perl-5.28.0/lib/perl5/site_perl
-I/nix/store/3fkxk27px7ajvf6akrfna3kmsnf34hv7-perl5.28.0-File-Next-1.16/lib/perl5/site_perl
-I/nix/store/c5a3d01x5n14f97hr2ni45z39cbqm6hk-perl-5.28.0/lib/perl5/site_perl
-I/nix/store/3fkxk27px7ajvf6akrfna3kmsnf34hv7-perl5.28.0-File-Next-1.16/lib/perl5/site_perl
-I/nix/store/93i93v14dsmvvb1p06ny9sdwirhz4gca-perl5.28.0-ack-2.24/lib/perl5/site_perl
```

Manually calling `/nix/store/c5a3d01x5n14f97hr2ni45z39cbqm6hk-perl-5.28.0/bin/perl` works fine. Deleting the shebang from the `ack` script and calling it manually like this works:
`/nix/store/c5a3d01x5n14f97hr2ni45z39cbqm6hk-perl-5.28.0/bin/perl -I/nix/store/3fkxk27px7ajvf6akrfna3kmsnf34hv7-perl5.28.0-File-Next-1.16/lib/perl5/site_perl bin/ack --help`

So I just removed the duplicate paths from the `ack` shebang and it works fine:
```
#!/nix/store/c5a3d01x5n14f97hr2ni45z39cbqm6hk-perl-5.28.0/bin/perl
-I/nix/store/3fkxk27px7ajvf6akrfna3kmsnf34hv7-perl5.28.0-File-Next-1.16/lib/perl5/site_perl
-I/nix/store/93i93v14dsmvvb1p06ny9sdwirhz4gca-perl5.28.0-ack-2.24/lib/perl5/site_perl
-I/nix/store/c5a3d01x5n14f97hr2ni45z39cbqm6hk-perl-5.28.0/lib/perl5/site_perl
```

Not sure why this problem exists though. Maybe duplicate include directories in shebangs should be fixed in the `buildPerlPackage` function?
