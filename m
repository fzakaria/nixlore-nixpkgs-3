From: "Invizory" <Invizory@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: 10.0.10 -> 11.0.0
Date: Wed, 30 Dec 2026 12:30:08 +0000
Message-ID: <609202.rc5098003553@nixpkgs.nixlore.dev>
In-Reply-To: <609202.patch.31b21b33de56@nixpkgs.nixlore.dev>
References: <609202@nixpkgs.nixlore.dev> <609202.patch.31b21b33de56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609202#discussion_r5098003553
X-GitHub-Login: Invizory
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230123008.Qm13fy6qbHMtYK5eRFHz5QWQAHye5sLm-v6lmp7LkUw@z>

> diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
> @@ -32,30 +33,30 @@
> [...]
>    oneCrl = fetchurl {
>      # https://firefox.settings.services.mozilla.com/v1/buckets/security-state/collections/onecrl/changeset?_expected=0 is probably mutable
> -    url = "https://web.archive.org/web/20261107133341/https://firefox.settings.services.mozilla.com/v1/buckets/security-state/collections/onecrl/changeset?_expected=0";
> +    url = "https://web.archive.org/web/20261222103533/https://firefox.settings.services.mozilla.com/v1/buckets/security-state/collections/onecrl/changeset?_expected=0";
>      name = "firefox-onecrl";
> -    hash = "sha256-dcYd2cPIGHZKqDBYOQra8i866wh4Owl17k7WYoDKbM4=";
> +    hash = "sha256-EBV2EqLrW5UtPkgitQnJU+0RGaIFMlENItwX9L3oCp8=";
>    };

I ran into Wayback Machine rate limits (HTTP 429) when fetching `firefox-onecrl`, which caused the Zotero build to fail.

Could we use the [OneCRL dump from Mozilla's repository](https://github.com/mozilla-firefox/firefox/blob/e9c1f763ce22d38b855a22930e120be0f1300225/services/settings/dumps/security-state/onecrl.json), pinned to a specific commit, instead?

Something along these lines:

```nix
oneCrlDump = fetchurl {
  name = "firefox-onecrl.json";
  url = "https://raw.githubusercontent.com/mozilla-firefox/firefox/e9c1f763ce22d38b855a22930e120be0f1300225/services/settings/dumps/security-state/onecrl.json";
  hash = "sha256-6OWvs+1IpbmMjjEzF8hNliZgVDHvado4oBX6xvwNkSk=";
};

oneCrl = runCommandLocal "firefox-onecrl" { } ''
  ${jq}/bin/jq '{changes: .data, timestamp}' ${oneCrlDump} > "$out"
'';
```

If keeping the snapshot date visible in the package definition is desirable, we could also use `jq` with an explicit date check:

```nix
oneCrl = runCommandLocal "firefox-onecrl" { } ''
  ${jq}/bin/jq -e '
    if (.timestamp / 1000 | strftime("%Y-%m-%d")) == "2026-12-21"
    then {changes: .data, timestamp}
    else error("Unexpected OneCRL snapshot date")
    end
  ' ${oneCrlDump} > "$out"
'';
```
