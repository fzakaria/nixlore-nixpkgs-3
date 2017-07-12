From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to maintain a long-lived custom nixpkgs tree?
Date: Wed, 12 Jul 2017 12:42:38 +0000
Message-ID: <27312.c314757428@nixpkgs.nixlore.dev>
In-Reply-To: <27312@nixpkgs.nixlore.dev>
References: <27312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27312#issuecomment-314757428
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am looking for a solution that allows me to collaborate with other people "downstream." It needs to be possible for other people to contribute to our tree and help to maintain it, much like the way the upstream nixpkgs master branch is maintained (**except that downstream we will be making changes specifically to support one application.**)

Whole of Nixpkgs is big, and if you're working on supporting an application then I think most of the commits that happen in Nixpkgs are just noise. For clarity of revision history as well as what code is application-specific and what not, I suggest using an overlay. If you eventually want to upstream a change, then you can copy and paste it and create a commit in a Nixpkgs branch. As you can then remove it from your overlay, you can include a link to the Nixpkgs commit. That way your history remains clear.
