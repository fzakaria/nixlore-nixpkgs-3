From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cri-o: 1.17.3 -> 1.18.0
Date: Fri, 24 Apr 2020 07:50:36 +0000
Message-ID: <85869.c618861197@nixpkgs.nixlore.dev>
In-Reply-To: <85869@nixpkgs.nixlore.dev>
References: <85869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85869#issuecomment-618861197
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think `buildGoModule` is needed as the go deps are already vendored?

Right, I *thought* of that too *after* commenting :sweat_smile:. With go 1.14, `go build` will use the `vendor` folder if it's present (à-la `go build -mod=vendor`). I wonder if long-term we should have only one `buildGo…` function that would support *all the thing* :angel:.
