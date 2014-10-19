From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.4.6 -> 2.6.1
Date: Sun, 19 Oct 2014 04:09:06 +0000
Message-ID: <4544.c59638764@nixpkgs.nixlore.dev>
In-Reply-To: <4544@nixpkgs.nixlore.dev>
References: <4544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4544#issuecomment-59638764
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is, the pkgconfig module versions are the versions that were chosen by the upstream authors, and that's what the configure scripts want to know.
2.4.6 is just a version number... If 2.4.7 ever gets released, you will now either have an attribute that doesn't reflect the correct version or a big-ish changeset like now to adjust everything to webkitgtk247.

So I think it would be best to either:
- change the attribute to `webkitgtk24x`
- change both attributes to `webkitgtk2-3` and `webkitgtk2-4`
