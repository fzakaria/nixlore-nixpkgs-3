From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update boehm-gc to 7.6
Date: Thu, 01 Dec 2016 18:50:15 +0000
Message-ID: <20753.c264258711@nixpkgs.nixlore.dev>
In-Reply-To: <20753@nixpkgs.nixlore.dev>
References: <20753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20753#issuecomment-264258711
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, the current way I build the new version of boehm-gc is a172266a83fda28dea376c83d24a5aaa873cf2ca. (a workaround for me)
It seems that the new version of boehm-gc requires libatomic_ops to be installed or have its source avaliable before building. The strange thing is `buildInputs = [ libatomic_ops ];` have no effect (libatomic_ops still cannot be found when configuring), so I use the latter approach.
