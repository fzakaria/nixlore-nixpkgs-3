From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] elk: 7.x -> 8.19.25 (elasticsearch, logstash, beats); drop journalbeat
Date: Mon, 12 Oct 2026 12:40:49 +0000
Message-ID: <525946.rc4248102888@nixpkgs.nixlore.dev>
In-Reply-To: <525946.patch.3b088211dc5a@nixpkgs.nixlore.dev>
References: <525946@nixpkgs.nixlore.dev> <525946.patch.3b088211dc5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525946#discussion_r4248102888
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261012124049.lUVb6Wnd4PpmNKc1mahbRcTH6soHqkIq1diOLnN3TRc@z>

> diff --git a/pkgs/by-name/fi/filebeat8/package.nix b/pkgs/by-name/fi/filebeat8/package.nix

these changes should be guarded behind a `lib.meta.availableOn stdenv.hostPlatform systemdLibs`, this way we don't have to drop darwin support for this package
