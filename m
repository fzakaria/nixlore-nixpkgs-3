From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prometheus 2.x support for 18.03
Date: Tue, 23 Jan 2018 01:25:20 +0000
Message-ID: <34166.c359638534@nixpkgs.nixlore.dev>
In-Reply-To: <34166@nixpkgs.nixlore.dev>
References: <34166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34166#issuecomment-359638534
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, the lack of a data migration path from v1 to v2 stinks.  Maybe we could introduce a separate `prometheus_2` service and keep both available in tandem for a release cycle, with deprecation warnings?  Or rename the current prometheus to `prometheusLegacy` (or something), introduce v2 as the new `prometheus` service, and use the `stateVersion` option to require user intervention before continuing - either by switching to prometheusLegacy and keeping their data, or by bumping stateVersion to 18.03 and dropping their old prometheus 1.8 data.  If we put the v2 data in a different directory it would be up to the user to delete the old data once they're ready, as you suggested.
