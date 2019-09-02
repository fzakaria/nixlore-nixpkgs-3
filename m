From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rfc6555: init at 0.0.0
Date: Mon, 02 Sep 2019 13:38:50 +0000
Message-ID: <67936.c527151654@nixpkgs.nixlore.dev>
In-Reply-To: <67936@nixpkgs.nixlore.dev>
References: <67936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67936#issuecomment-527151654
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@endocrimes: Yeah, I tried it before and arrived at the same conclusion. Just thought it might make sense to leave a remark in the code so it can be patched in the future or just inform. 

To my knowledge wrt. network access - while there might be some ways to hack around the sandbox, we shouldn't go there, as it would potentially sacrifice purity reproducibility. But also better to not keep hitting external resources from the build-infra. 

So often such tests are either selectively disabled/removed or patched to not rely on external resources (ideally upstream of course).
