From: "danielpcox" <danielpcox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go doesn't install on darwin (llvm related error about 'aranges')
Date: Fri, 06 May 2016 15:58:52 +0000
Message-ID: <14208.c217483663@nixpkgs.nixlore.dev>
In-Reply-To: <14208@nixpkgs.nixlore.dev>
References: <14208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14208#issuecomment-217483663
X-GitHub-Login: danielpcox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's TestDwarfAranges that's failing,
https://github.com/golang/go/blob/go1.6.2/src/runtime/runtime-lldb_test.go#L215-L220
and it seems that the binary output by `go build` doesn't contain this "__debug_aranges" section of the Mach-O binary.
