From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-httpd: do not run anything as root
Date: Sat, 02 Mar 2019 13:30:13 +0000
Message-ID: <56304.c468920838@nixpkgs.nixlore.dev>
In-Reply-To: <56304@nixpkgs.nixlore.dev>
References: <56304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56304#issuecomment-468920838
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This option does not work.

I see the problem. The way these submodules are called I don't believe they can modify the global config (anyone please correct me if I'm wrong). I can imagine there would be some hacky workarounds someone could write to allow subservices to modify the config, but that seems like the wrong path to go down.

There has been discussion on the state of subservices in the past, but it is a complicated topic and never seems to end up with a solution. See https://github.com/NixOS/nixpkgs/issues/6960, https://github.com/NixOS/nixpkgs/issues/18977, and https://github.com/NixOS/nixpkgs/issues/22067.

I'm of the opinion that several of these subservices (specifically the ones that use php) shouldn't exist as apache subservices, but as their own modules utilizing phpfpm. If limesurvey was moved to a module of its own and used phpfpm this problem wouldn't exist, and limesurvey could be served up over either apache, nginx, or any other web server which supports this.

The remaining subservices which aren't using php look like they probably only require minimal changes (if any) to work without any root privileges which is probably a good idea anyways... Anyone who maintains their own private subservices outside of nixpkgs could have problems with this, but I think that risk is minimal and with documentation in the release notes that isn't a big concern.

I think several things need to happen before this PR can go much further, but I'm interested in helping out so I might take a stab at converting a php subservice to its own module and seeing how that goes.

- [x] in no way required, but would be awesome if this change was made first: https://discourse.nixos.org/t/postgresql-module-vs-mysql-module/2243/3
- [x] foswiki ~~startupScript to be modified to assume "vardir" already exists, and fail with an error message otherwise~~ dropped
- [x] limesurvey moved to its own module and utilize phpfpm, documentation updated, and for bonus points a nixos test written
- [x] mediawiki moved to its own module and utilize phpfpm, documentation updated, and for bonus points a nixos test written (https://github.com/NixOS/nixpkgs/pull/62748)
- [x] phabricator ~~moved to its own module and utilize phpfpm, documentation updated, and for bonus points a nixos test written (note a phd module exists which could then be merged with the new phabricator module)~~ dropped
- [x] trac ~~startupScript calls mkdir /var/trac which needs to be called some other way... or this could be moved to its own module and from that module modify services.httpd like other modules do (see nagios)~~ dropped
- [x] wordpress moved to its own module and utilize phpfpm, documentation updated, and for bonus points a nixos test written
- [x] zabbix subservice could probably just be moved into the existing zabbix module (https://github.com/NixOS/nixpkgs/pull/63844)
- [x] tomcat-connector can hopefully just be dropped, or integrated right into the `httpd` module (https://github.com/NixOS/nixpkgs/pull/64052)

@Izorkin thoughts?
