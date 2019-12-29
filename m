From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wings: 2.2.4 -> 2.2.5
Date: Sun, 29 Dec 2019 04:46:21 +0000
Message-ID: <76457.c569474525@nixpkgs.nixlore.dev>
In-Reply-To: <76457@nixpkgs.nixlore.dev>
References: <76457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76457#issuecomment-569474525
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs on NixOS. But has immediate errors when attempting to use it:
```
Erlang/OTP 21 [erts-10.3.5.2] [source] [64-bit] [smp:16:16] [ds:16:16:10] [async-threads:1] [hipe]

Eshell V10.3.5.2  (abort with ^G)
1> OpenCL not available: {opencl_failed_previously,
                          "/home/tom/.cache/Wings3D/opencl_tmp.txt"}
Could not initialize OpenCL: env lighting limited
Internal Error
Version: 2.2.5
2019-12-28T23:45:32.392439-05:00 warning:
The on_load function for module wings_pick_nif returned:
{error,{load_failed,"Failed to load NIF library: '/nix/store/1bs0ngp0rkpl0ja07z7lps7niv85ha5w-wings-2.2.5/lib/wings-2.2.5/priv/wings_pick_nif.so: cannot open shared object file: No such file or directory'"}}

OS: Linux 5.3.8 x86_64
GPU: Intel Open Source Technology Center | Mesa DRI Intel(R) UHD Graphics 630 (Coffeelake 3x8 GT2)
Window: geom
Reason: undef

Stack trace:
[{wings_pick_nif,pick_matrix,[196.0,265.0,5.0,5.0,{0,0,630,928}],[]},
 {wings_pick,set_pick_matrix,6,[{file,"wings_pick.erl"},{line,681}]},
 {wings_pick,raw_pick,3,[{file,"wings_pick.erl"},{line,667}]},
 {wings_pick,do_pick,3,[{file,"wings_pick.erl"},{line,655}]},
 {wings_pick,paint_pick,3,[{file,"wings_pick.erl"},{line,85}]},
 {wings,handle_event_1,2,[{file,"wings.erl"},{line,391}]},
 {wings_wm,handle_event,3,[{file,"wings_wm.erl"},{line,1015}]},
 {wings_wm,send_event,2,[{file,"wings_wm.erl"},{line,982}]},
 {wings_wm,do_dispatch,2,[{file,"wings_wm.erl"},{line,883}]},
 {wings_wm,get_and_dispatch,0,[{file,"wings_wm.erl"},{line,681}]},
 {wings,init_part2,3,[{file,"wings.erl"},{line,108}]},
 {proc_lib,init_p_do_apply,3,[{file,[...]},{line,...}]}]
```
