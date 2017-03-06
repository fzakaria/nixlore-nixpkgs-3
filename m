From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riak-cs: added test
Date: Mon, 06 Mar 2017 14:16:15 +0000
Message-ID: <23105.c284407290@nixpkgs.nixlore.dev>
In-Reply-To: <23105@nixpkgs.nixlore.dev>
References: <23105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23105#issuecomment-284407290
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrm. No, I can't -- the test fails for me on my unloaded, fast  laptop. Definitely won't pass on hydra.

```
master# (stanchion@127.0.0.1)1> [os_mon] memory supervisor port (memsup): Erlang has closed
master# [os_mon] cpu supervisor port (cpu_sup): Erlang has closed
master# {"Kernel pid terminated",application_controller,"{application_start_failure,stanchion,{{riak_connect_failed,{{tcp,econnrefused},\"127.0.0.1\",8087}},{stanchion_app,start,[normal,[]]}}}"}
master# Kernel pid terminated (application_controller) ({application_start_failure,stanchion,{{riak_connect_failed,{{tcp,econnrefused},"127.0.0.1",8087}},{stanchion_app,start,[normal,[]]}}})
master: exit status 0
```

can we use `$machine->waitForOpenPort(8087);` instead of this arbitrary sleep?
