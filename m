From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] why3: 0.88.3 -> 1.0.0
Date: Mon, 23 Jul 2018 15:52:14 +0000
Message-ID: <43819.c407106782@nixpkgs.nixlore.dev>
In-Reply-To: <43819@nixpkgs.nixlore.dev>
References: <43819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43819#issuecomment-407106782
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I think I was incorrect: I can see in the configure script that `zarith` can replace `num`, but it seems that even then, `num` is still required. Perhaps `num` was somehow being propagated on `x86-64` and that's why the configure script didn't fail for me, even though `num` wasn't explicitly added to the `buildInputs`.

So I think you were right in adding `num`. Thanks and sorry for the noise!
