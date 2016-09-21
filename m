From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkvtoolnix: building does not find qt5
Date: Wed, 21 Sep 2016 14:43:38 +0000
Message-ID: <18796.c248633910@nixpkgs.nixlore.dev>
In-Reply-To: <18796@nixpkgs.nixlore.dev>
References: <18796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18796#issuecomment-248633910
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But mkvtoolnix uses drake as a building helper. I do not know how to make one aware of the other.

The default hooks make `g++` and `gcc` aware of the Qt libraries. IIUC, `drake` is only a replacement for `make`, so getting this to work will probably involve modifying the Qt checks that the `mkvtoolnix` project is performing. That will take some familiarity with their build system.
