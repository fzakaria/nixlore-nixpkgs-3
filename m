From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: use buildEnv for application, remove PYTHONPATH wrapper
Date: Tue, 16 Aug 2016 13:45:16 +0000
Message-ID: <16672.c240105974@nixpkgs.nixlore.dev>
In-Reply-To: <16672@nixpkgs.nixlore.dev>
References: <16672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16672#issuecomment-240105974
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed. `python.buildEnv` will need to get an extra parameter, `outputs ? [ "out" ]` then which will be `"bin"` in case of an application.
