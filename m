From: "selaux" <selaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: init at 11.5.0
Date: Fri, 21 Dec 2018 09:20:45 +0000
Message-ID: <48911.c449327308@nixpkgs.nixlore.dev>
In-Reply-To: <48911@nixpkgs.nixlore.dev>
References: <48911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48911#issuecomment-449327308
X-GitHub-Login: selaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Tried again after rebasing on master, same issue still persists. My `/tmp` folder size is 12 Gb, that should be sufficient to build nodejs right? @marsam What size should it be increased to?

Regarding nodejs `11.5.0` they seem to have introduced a new dependency `llhttp` that should be a replacement for `http-parser` in the long term. But for `11.5.0` both parsers seem to be required. See https://github.com/nodejs/node/issues/24730. So this one requires a little more effort.
