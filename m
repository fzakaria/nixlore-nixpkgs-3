From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: 0.4.1 -> 1.0.0
Date: Tue, 18 Dec 2018 12:19:50 +0000
Message-ID: <52437.c448201899@nixpkgs.nixlore.dev>
In-Reply-To: <52437@nixpkgs.nixlore.dev>
References: <52437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52437#issuecomment-448201899
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same error with that snippet, which makes sense to me. The following should run the same tests should they not?

```
${cudaStubEnv}python test/run_test.py --include cpp_extensions
${cudaStubEnv}python test/run_test.py --exclude dataloader sparse torch utils thd_distributed distributed cpp_extensions
```

```
${cudaStubEnv}python test/run_test.py --exclude dataloader sparse torch utils thd_distributed distributed
```
