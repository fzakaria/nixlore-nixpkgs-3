From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow (python 2.7) breaks at runtime if listed after protobuf in buildInputs
Date: Thu, 22 Mar 2018 15:47:06 +0000
Message-ID: <37609.c375354969@nixpkgs.nixlore.dev>
In-Reply-To: <37609@nixpkgs.nixlore.dev>
References: <37609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37609#issuecomment-375354969
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's most likely because Tensorflow includes its own build of Protobuf, and `PYTHONPATH` interferes with that. I'm not yet sure what exactly happens, will try to investigate -- but most likely there's no simple fix.
