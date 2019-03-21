From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkl: incorrect install_name on Darwin
Date: Thu, 21 Mar 2019 14:15:58 +0000
Message-ID: <57697.c475246120@nixpkgs.nixlore.dev>
In-Reply-To: <57697@nixpkgs.nixlore.dev>
References: <57697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57697#issuecomment-475246120
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use install_name_tool with ```${darwin.cctools}/bin/install_name_tool```. Maybe we should hardcode it in fixDarwinDylibNames for this case?
