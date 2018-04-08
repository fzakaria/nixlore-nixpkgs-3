From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmlcopyeditor: init at 1.2.1.3
Date: Sun, 08 Apr 2018 23:00:43 +0000
Message-ID: <38545.r110303135@nixpkgs.nixlore.dev>
In-Reply-To: <38545@nixpkgs.nixlore.dev>
References: <38545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38545#pullrequestreview-110303135
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When I run it I get the error
```
SSE2 is enabled in Xerces-C++ library. Xerces-C++ didn't use them in a thread-safe way. It may cause program crashes (segmentation faults).

If it happens, please try compiling Xerces-C++ with SSE2 disabled.
```

Can you try do that? This would involve adding support for disabling this SSE2 thing in xerces and usint `xercesc.override { enableSSE2 = false; }` in your build inputs instead.

Other than this error the editor is working just fine, nice first PR!
