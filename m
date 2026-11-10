From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] elk: 7.x -> 8.19.25 (elasticsearch, logstash, beats); drop journalbeat
Date: Tue, 10 Nov 2026 14:52:56 +0000
Message-ID: <525946.c6770545303@nixpkgs.nixlore.dev>
In-Reply-To: <525946@nixpkgs.nixlore.dev>
References: <525946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525946#issuecomment-6770545303
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261110145256.0paN1PBTstuDhGZhbMNEcOC9j-zzUF8xhsFmpmTzwjU@z>

I started on Elasticsearch 8 separately in #586141 before I found this PR, and I've closed mine in favour of this one. Some findings from it that can help here:

1. **Version:** 8.19.24 is the latest 8.x release and includes the security fixes since 8.19.16.
2. **Bundled JDK:** The entitlements problem only affects JDK 21. JDK 21 still uses the `COMPAT` locale provider. On it, 8.19 aborts at startup with a `NotEntitledException` for `IsoCalendarDataProvider` whenever no file-based log4j appender has loaded the calendar data first, which is the case with the module's default console logging. With nixpkgs' `jdk25_headless`, it starts fine and `nixosTests.elk.unfree.ELK-8` passes. That makes the bundled `jdk/` directory and the `autoPatchelfIgnoreMissingDeps` list unnecessary.
3. **Platforms:** Elastic doesn't publish x86_64-darwin tarballs for 8.19, but `meta.platforms = lib.platforms.unix` still advertises it. `lib.attrNames hashes` restricts it to the three available platforms.
4. **Update script:** [This script](https://github.com/pathob/NixOS-nixpkgs/blob/elasticsearch8/pkgs/by-name/el/elasticsearch8/update.sh) updates the package and plugin hashes from Elastic's `.sha512` files. It expects sha512 plugin hashes, so the plugin hashes here would need to switch from sha256 first.

Disclosure: I made these findings and wrote this comment with Claude Code (claude-opus-5-5) and reviewed them myself.
