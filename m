From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: WWWCurl: fix CURL_DID_MEMORY_FUNC_TYPEDEFS build error
Date: Fri, 05 Aug 2016 23:52:53 +0000
Message-ID: <17548.c237991412@nixpkgs.nixlore.dev>
In-Reply-To: <17548@nixpkgs.nixlore.dev>
References: <17548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17548#issuecomment-237991412
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The travis build above failed building go-1.6.2 with the following test failure:

```
--- FAIL: TestGetfsstat (0.00s)
    syscall_bsd_test.go:31: an empty Statfs_t struct was returned
```

which https://github.com/golang/go/issues/16245#issuecomment-230351353 suggests might be due to a bad interaction between file system mount options and go's expectations. 

However, since I cannot reproduce the problem locally, I am not sure how to proceed.
