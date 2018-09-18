From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.0.52 -> 2.1.4
Date: Tue, 18 Sep 2018 07:31:48 +0000
Message-ID: <46599.rc218324861@nixpkgs.nixlore.dev>
In-Reply-To: <46599.patch.80026775de8d@nixpkgs.nixlore.dev>
References: <46599@nixpkgs.nixlore.dev> <46599.patch.80026775de8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46599#discussion_r218324861
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/fix-paths.patch b/pkgs/games/anki/fix-paths.patch
> @@ -1,99 +1,105 @@
> [...]
> +--- a/anki/lang.py
> ++++ b/anki/lang.py
> +@@ -78,17 +78,7 @@ def ngettext(single, plural, n):
> +     return localTranslation().ngettext(single, plural, n)
> +
>   def langDir():
> --    dir = os.path.join(os.path.dirname(
> --        os.path.abspath(__file__)), "locale")

What happens if `locale` would be in the anki directory?
