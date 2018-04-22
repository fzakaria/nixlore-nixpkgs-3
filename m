From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gperftools: 2.6.1 -> 2.6.3
Date: Sun, 22 Apr 2018 16:08:32 +0000
Message-ID: <36572.c383392393@nixpkgs.nixlore.dev>
In-Reply-To: <36572@nixpkgs.nixlore.dev>
References: <36572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36572#issuecomment-383392393
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
stack_trace_table.cc:60:14: note: if you supply your own aligned allocation functions, use -Wno-aligned-allocation-unavailable to silence this diagnostic
src/stack_trace_table.cc:117:16: error: aligned deallocation function of type 'void (void *, std::align_val_t) throw()' possibly unavailable on x86_64-apple-macosx10.10.0 [-Waligned-allocation-unavailable]
  void** out = new void*[out_len];
               ^
src/stack_trace_table.cc:117:16: note: if you supply your own aligned allocation functions, use -Wno-aligned-allocation-unavailable to silence this diagnostic
```
