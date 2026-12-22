From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.google-genai: 2.33.0 -> 3.9.0
Date: Tue, 22 Dec 2026 18:39:53 +0000
Message-ID: <602187.rc5022140691@nixpkgs.nixlore.dev>
In-Reply-To: <602187.patch.bd8e88cf5492@nixpkgs.nixlore.dev>
References: <602187@nixpkgs.nixlore.dev> <602187.patch.bd8e88cf5492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602187#discussion_r5022140691
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
> @@ -60,6 +60,11 @@
>  - `python3Packages.icalendar` 7.3.2 parses strings passed to `Component.from_ical()` as calendar data. To read a file, pass a `pathlib.Path` object.
>    See the [upstream changelog](https://github.com/PyCalendar/icalendar/blob/v7.3.2/CHANGES.rst#731-2026-11-20).
>  
> +- `python3Packages.google-genai` has been updated from 2.33.0 to 3.9.0, which contains breaking changes.
> +  Clients of the Gemini Developer API now default to API version `v1` instead of `v1beta`. The Live API, context caching and some model aliases, such as `gemini-flash-latest`, are only available on `v1beta`; set `GOOGLE_GENAI_API_VERSION=beta` to restore the previous default.
> +  The default HTTP client is now `httpx2` instead of `httpx`.

```suggestion
```

No need to mention httpx2, it's a fork of httpx
