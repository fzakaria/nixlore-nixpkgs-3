From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sysdig: segfaults
Date: Fri, 03 Mar 2017 13:16:04 +0000
Message-ID: <23404.c283950036@nixpkgs.nixlore.dev>
In-Reply-To: <23404@nixpkgs.nixlore.dev>
References: <23404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23404#issuecomment-283950036
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Thanks for the pointers, I now have a backtrace:
```
(gdb) backtrace
#0  0x000000000059eabb in scap_proc_get ()
#1  0x000000000053d5ed in sinsp::get_thread(long, bool, bool) ()
#2  0x00000000005370e2 in sinsp_threadinfo::set_cwd(char const*, unsigned int) ()
#3  0x0000000000539dc6 in sinsp_threadinfo::init(scap_threadinfo*) ()
#4  0x000000000053d8e3 in sinsp::on_new_entry_from_proc(void*, long, scap_threadinfo*, scap_fdinfo*, scap*) ()
#5  0x000000000059e259 in scap_proc_scan_proc_dir ()
#6  0x000000000059de68 in scap_proc_scan_proc_dir ()
#7  0x0000000000597954 in scap_open_live_int ()
#8  0x0000000000542a51 in sinsp::open(unsigned int) ()
#9  0x0000000000542e6d in sinsp::open(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >) ()
#10 0x000000000046893d in sysdig_init(int, char**) ()
#11 0x0000000000453730 in main ()
```
What is the best way to submit this in a reproducible way to the sysdig repo?
