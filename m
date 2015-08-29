From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] prometheus-*: fixes to deal with goPackages multiple-outputs changes
Date: Sat, 29 Aug 2015 22:02:02 +0000
Message-ID: <9539.c136056163@nixpkgs.nixlore.dev>
In-Reply-To: <9539@nixpkgs.nixlore.dev>
References: <9539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9539#issuecomment-136056163
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also worth noting is that protobuf.bin should be a nativeBuildInput and not
a regular buildInput. Cross compiling isn't working yet, but I would like
to make it possible eventually.

On Sat, Aug 29, 2015, 14:58 William Kennington william@wkennington.com
wrote:

> Most of this stuff should be in go-packages by now. I guess we still have
> a lot to do for that migration.
> 
> On Sat, Aug 29, 2015, 14:51 Benjamin Staffin notifications@github.com
> wrote:
> 
> > ## Everything that uses buildGoPackage is affected by that change :(
> > 
> > You can view, comment on, or merge this pull request online at:
> > 
> >   https://github.com/NixOS/nixpkgs/pull/9539
> > Commit Summary
> > - prometheus: Include console templates and libraries
> > - prometheus-*: fixes to deal with goPackages multiple-outputs changes
> > 
> > File Changes
> > - _M_ pkgs/servers/monitoring/prometheus/alertmanager/default.nix
> >   https://github.com/NixOS/nixpkgs/pull/9539/files#diff-0 (8)
> > - _M_ pkgs/servers/monitoring/prometheus/cli/default.nix
> >   https://github.com/NixOS/nixpkgs/pull/9539/files#diff-1 (6)
> > - _M_ pkgs/servers/monitoring/prometheus/collectd_exporter/default.nix
> >   https://github.com/NixOS/nixpkgs/pull/9539/files#diff-2 (6)
> > - _M_ pkgs/servers/monitoring/prometheus/default.nix
> >   https://github.com/NixOS/nixpkgs/pull/9539/files#diff-3 (12)
> > - _M_ pkgs/servers/monitoring/prometheus/haproxy_exporter/default.nix
> >   https://github.com/NixOS/nixpkgs/pull/9539/files#diff-4 (6)
> > - _M_ pkgs/servers/monitoring/prometheus/mesos_exporter/default.nix
> >   https://github.com/NixOS/nixpkgs/pull/9539/files#diff-5 (6)
> > - _M_ pkgs/servers/monitoring/prometheus/mysqld_exporter/default.nix
> >   https://github.com/NixOS/nixpkgs/pull/9539/files#diff-6 (6)
> > - _M_ pkgs/servers/monitoring/prometheus/nginx_exporter/default.nix
> >   https://github.com/NixOS/nixpkgs/pull/9539/files#diff-7 (6)
> > - _M_ pkgs/servers/monitoring/prometheus/node_exporter/default.nix
> >   https://github.com/NixOS/nixpkgs/pull/9539/files#diff-8 (6)
> > - _M_ pkgs/servers/monitoring/prometheus/prom2json/default.nix
> >   https://github.com/NixOS/nixpkgs/pull/9539/files#diff-9 (6)
> > - _M_ pkgs/servers/monitoring/prometheus/pushgateway/default.nix
> >   https://github.com/NixOS/nixpkgs/pull/9539/files#diff-10 (8)
> > - _M_ pkgs/servers/monitoring/prometheus/statsd_bridge/default.nix
> >   https://github.com/NixOS/nixpkgs/pull/9539/files#diff-11 (6)
> > 
> > Patch Links:
> > - https://github.com/NixOS/nixpkgs/pull/9539.patch
> > - https://github.com/NixOS/nixpkgs/pull/9539.diff
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/9539.
