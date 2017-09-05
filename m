From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tigervnc references /usr/bin/ssh for launching tunnel
Date: Tue, 05 Sep 2017 06:31:36 +0000
Message-ID: <29003.c327083625@nixpkgs.nixlore.dev>
In-Reply-To: <29003@nixpkgs.nixlore.dev>
References: <29003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29003#issuecomment-327083625
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just add to the package and make a pull request:

```
postPatch = ''
  substituteInPlace ava/com/tigervnc/vncviewer/Parameters.java \
   --replace '/usr/bin/ssh' '${ssh}/bin/ssh'
''
```
