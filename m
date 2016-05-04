From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Just strip everything by default
Date: Wed, 04 May 2016 12:10:05 +0000
Message-ID: <15087.c216841323@nixpkgs.nixlore.dev>
In-Reply-To: <15087@nixpkgs.nixlore.dev>
References: <15087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15087#issuecomment-216841323
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, seems better as the fix has complications.
Now that I am testing it properly, it appears that stripping an empty file for example is not safe.
if the file contains only a line break, then strip fails with a "File truncated" error.

So this patch also requires small adjustments in other derivations.
