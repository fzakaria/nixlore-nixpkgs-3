From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchpatch doesn't notice changes to other arguments
Date: Sun, 10 Feb 2019 08:27:28 +0000
Message-ID: <48567.c462113505@nixpkgs.nixlore.dev>
In-Reply-To: <48567@nixpkgs.nixlore.dev>
References: <48567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48567#issuecomment-462113505
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think you can really change anything while keeping _exactly_ the same semantics.  AFAIK the main point of `fetchpatch` is to ignore the changes done by generating them dynamically (by SW that changes over time), so that we don't need to update hashes from time to time.  That part would be kept by the suggested approach.  On the other hand, the advantage doesn't seem too significant to _myself_, and it might be a little more confusing to some people, as you suggest (while perhaps less confusing to others).
