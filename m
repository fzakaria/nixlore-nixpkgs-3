From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] FreeType 2.7.1 and Fontconfig defaults
Date: Mon, 27 Mar 2017 14:23:26 +0000
Message-ID: <23819.c289469037@nixpkgs.nixlore.dev>
In-Reply-To: <23819@nixpkgs.nixlore.dev>
References: <23819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23819#issuecomment-289469037
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I use default fontconfig settings sans DPI, difference is most visible with Source Code Pro (in Emacs).

@abbradar I too use Source Code Pro in Emacs. The old `fontconfig-ultimate` settings substitute `Source Code Pro Medium` for `Source Code Pro`. The new settings (correctly) resolve `Source Code Pro` to `Source Code Pro Regular` which is thinner and (in my opinion) uglier. I recommend setting your Emacs font to `Source Code Pro Medium`.

For debugging, you actually want to run `FC_DEBUG=1 fc-match "Source Code Pro"`. `fc-pattern` only shows you the pattern that will be generated; it does not show actual results! For example, `fc-pattern` will happily report no error for fonts that don't exist.
