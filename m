From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbdime: init at 1.0.6
Date: Mon, 27 May 2019 04:41:17 +0000
Message-ID: <61606.c496075020@nixpkgs.nixlore.dev>
In-Reply-To: <61606@nixpkgs.nixlore.dev>
References: <61606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61606#issuecomment-496075020
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, a number of python packages hardcode `jsonshema~=2.6`. This can be fixed by adding `sed -i "s/jsonschema~=2.6/jsonschema/" requirements/base.txt` to `postPatch`. Should I do all of this in this pull request or make a new one for jsonschema?
