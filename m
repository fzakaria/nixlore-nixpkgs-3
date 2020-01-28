From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative hydra configuration misses inputs
Date: Tue, 28 Jan 2020 17:27:46 +0000
Message-ID: <78717.c579363826@nixpkgs.nixlore.dev>
In-Reply-To: <78717@nixpkgs.nixlore.dev>
References: <78717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78717#issuecomment-579363826
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was really the spec.json that I messed up. One of the `inputs` was accidentally
```
      "stableBranch": true,
```
when it should have been:
```
      "stableBranch": { "type": "boolean", "value": "true"},
```
Sorry for the noise.
