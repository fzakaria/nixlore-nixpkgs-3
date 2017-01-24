From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages
Date: Tue, 24 Jan 2017 13:30:40 +0000
Message-ID: <11501.c274802781@nixpkgs.nixlore.dev>
In-Reply-To: <11501@nixpkgs.nixlore.dev>
References: <11501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11501#issuecomment-274802781
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, each option can choose the merge function.

Yeah, exactly.
`outputsToInstall :: [outputs] -> [outputs]`

Then the user can say

```
outputsToInstall = old: old ++ [ "devdoc" ];
outputsToInstall = const [ "out" "man" "devdoc" ];
```

or similar.
