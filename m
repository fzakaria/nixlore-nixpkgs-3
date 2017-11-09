From: "mkocha2" <mkocha2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Release quality 17.09
Date: Thu, 09 Nov 2017 18:25:27 +0000
Message-ID: <31045.c343246015@nixpkgs.nixlore.dev>
In-Reply-To: <31045@nixpkgs.nixlore.dev>
References: <31045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31045#issuecomment-343246015
X-GitHub-Login: mkocha2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc

I upgraded one server to 17.09. Another system upgrade broke idempotency.

That is, `nixos-rebuild switch;nixos-rebuild switch != nixos-rebuild switch`. It is my understanding that the NixOS organization claims to achieve the opposite.

On the same system where idempotency was broken, shell fonts are broken too. So, I now get to enjoy some terrible slanted font. So, now I get to spend time on figuring out how to undo the incompetence of someone responsible for the release. Things don't break by themselves. It seems it is https://github.com/NixOS/nixpkgs/issues/31294.

Flash video/audio in Chrome also doesn't work anymore.

I switched back to 17.03 again to have a working system.

The i686 device is an end user laptop. If it runs a browser (don't care which one as long as it is graphical) and an ssh client.

Regarding your tests, I took a look at one of your links and found a build with a green checkmark which said ( https://hydra.nixos.org/build/63781841#tabs-summary )
```
server# [   27.174097] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.10.2-0-g5f4c7b1-prebuilt.qemu-project.org 04/01/2014
server# [   27.179101]  ffffa155d76039a8 ffffffff90af7b12 0000000000000000 0000000000000000
server# [   27.180555]  ffffa155d76039e8 ffffffff9086f3ab 000001ec90c90135 ffffa155d48c5800
server# [   27.182066]  ffffa155d3d5d800 ffffa155d3d5e888 ffffa155d3c1da00 0000000000000000
server# [   27.183307] Call Trace:
client1# [   12.469497] dhcpcd[645]: Failed to try-reload-or-restart ntpd.service: Unit ntpd.service not found.
server# [   27.183857]  <IRQ> [   27.184156]  [<ffffffff90af7b12>] dump_stack+0x63/0x81
server# [   27.185127]  [<ffffffff9086f3ab>] __warn+0xcb/0xf0
server# [   27.185811]  [<ffffffff9086f49d>] warn_slowpath_null+0x1d/0x20
server# [   27.186968]  [<ffffffff908f8b13>] cgroup_get+0x53/0x60
server# [   27.187702]  [<ffffffff908ff080>] cgroup_sk_alloc+0x50/0xe0
server# [   27.188316]  [<ffffffff90c935fe>] sk_clone_lock+0x2fe/0x3c0
server# [   27.189258]  [<ffffffff90cf74f6>] inet_csk_clone_lock+0x16/0xf0
server# [   27.190270]  [<ffffffff90d12dc3>] tcp_create_openreq_child+0x23/0x4c0
client1# [   12.475306] nscd[713]: 713 monitoring file `/etc/passwd` (1)
server# [   27.191522]  [<ffffffff90d11667>] tcp_v4_syn_recv_sock+0x47/0x350
server# [   27.192466]  [<ffffffff90d13acd>] tcp_check_req+0x35d/0x4f0
server# [   27.193388]  [<ffffffff90d60fb4>] ? tcp_v4_inbound_md5_hash+0x63/0x18a
server# [   27.195173]  [<ffffffff90d12863>] tcp_v4_rcv+0x513/0xa00
server# [   27.196059]  [<ffffffff90ce9f64>] ? ip_route_input_noref+0xbb4/0xe70
server# [   27.197068]  [<ffffffff90cebb36>] ip_local_deliver_finish+0x96/0x1c0
server# [   27.198072]  [<ffffffff90cebe10>] ip_local_deliver+0x60/0xd0
server# [   27.198887]  [<ffffffff90ceb7c8>] ip_rcv_finish+0x118/0x3f0
server# [   27.199836]  [<ffffffff90cec0e3>] ip_rcv+0x263/0x370
server# [   27.201042]  [<ffffffff90d213eb>] ? arp_rcv+0x10b/0x1a0
server# [   27.202384]  [<ffffffff90caadc5>] __netif_receive_skb_core+0x505/0xa30
server# [   27.203493]  [<ffffffff90d17fbc>] ? tcp4_gro_receive+0x11c/0x1c0
client1# [   12.488737] nscd[713]: 713 monitoring directory `/etc` (2)
server# [   27.204791]  [<ffffffff90d27d72>] ? inet_gro_receive+0x202/0x2a0
server# [   27.205962]  [<ffffffff90cab308>] __netif_receive_skb+0x18/0x60
server# [   27.206862]  [<ffffffff90cab373>] netif_receive_skb_internal+0x23/0x80
server# [   27.207986]  [<ffffffff90cac132>] napi_gro_receive+0xc2/0xe0
server# [   27.208896]  [<ffffffffc04310fd>] virtnet_receive+0x23d/0x870 [virtio_net]
server# [   27.210171]  [<ffffffffc043174d>] virtnet_poll+0x1d/0x80 [virtio_net]
server# [   27.211394]  [<ffffffff90cabb66>] net_rx_action+0x216/0x350
server# [   27.212362]  [<ffffffffc03c5504>] ? vring_interrupt+0x34/0x80 [virtio_ring]
server# [   27.213595]  [<ffffffff90d6ca54>] __do_softirq+0x104/0x28c
server# [   27.214306]  [<ffffffff90875466>] irq_exit+0xb6/0xc0
server# [   27.214981]  [<ffffffff90d6c7a4>] do_IRQ+0x54/0xd0
server# [   27.215702]  [<ffffffff90d6a882>] common_interrupt+0x82/0x82
client1# [   12.500208] dhcpcd[645]: Failed to try-reload-or-restart openntpd.service: Unit openntpd.service not found.
server# [   27.216492]  <EOI> [   27.217018]  [<ffffffff90d69746>] ? native_safe_halt+0x6/0x10
server# [   27.217974]  [<ffffffff90d69480>] default_idle+0x20/0xd0
server# [   27.218942]  [<ffffffff9082f99f>] arch_cpu_idle+0xf/0x20
server# [   27.219919]  [<ffffffff90d69893>] default_idle_call+0x23/0x30
server# [   27.220955]  [<ffffffff908adbf1>] cpu_startup_entry+0x1c1/0x230
server# [   27.222225]  [<ffffffff90d627f7>] rest_init+0x77/0x80
server# [   27.223298]  [<ffffffff91111f71>] start_kernel+0x42c/0x439
server# [   27.224237]  [<ffffffff91111120>] ? early_idt_handler_array+0x120/0x120
server# [   27.225696]  [<ffffffff911112ca>] x86_64_start_reservations+0x24/0x26
```
to me that says that the QA on the tests themselves is lacking. One of the prerequisites for testing an application is a working system. That is already not working here, so at that point I stopped reading output.

While everyone hearts your reaction, this self congratulatory attitude seems overly positive. Perhaps I have different metrics regarding success, though. For example, you count thousands of PRs being merged as an achievement. I count the work of e.g. Ericson2314 as one feature of interest (if it works) despite it being spread out over many PRs. As a leadership principle, undesired behavior should not be encouraged. By celebrating a meaningless metric like the number of merged updates, you only achieve tired contributors (because pressing a merge button cannot possibly be more boring), who at some point will be bored and stop.

When people dig a tunnel with a teaspoon you are the one cheering to the team, while I am there thinking: [why don't they call 3M](https://www.youtube.com/watch?v=LoRIztYmWjY)?

Your message about my "negativity not being welcome" seems to be straight from SJW hell. While Nix and NixOS do some things pretty good, there is also a lot of stuff which is terrible. Implying you only want "happy thoughts" essentially is not leadership, it's a culture suited for the gulags.

When someone throws shit in your face, are you also going to describe it as a warm welcome gift?

I am not sure whether this is an American thing, but I can assure you that it is not normal to take criticism this badly.

In short, your message is more passive aggressive than it should receive a heart. In the future stick to the facts please. The facts are that 17.09 was not ready for use, even today.

@fpletz You are allowed to test and build unfree packages in a lot of cases. Redistributing the resulting builds just is not always allowed. But distributing the recipe for building something and claiming you have followed that recipe and ended up with something that works is perfectly fine. There are a few database vendors which say that you cannot publish benchmarks, but simply saying that you cannot do it, is just lying. Perhaps you don't want to do it or you have no interest in it. Perhaps there is nobody in the entire community interested in it.

That still doesn't mean that it cannot be done.

So, building a piece of software and then not distributing it to entities who are not a member of the NixOS organisation is perfectly legal.

This particular contribution to the manual is of negative value, because it doesn't reference any policy and provides no legal reason. As such, you have just inflated the size of the manual prematurely and someone else (me in this case) needs to point out the fact that you need to redo it again.
