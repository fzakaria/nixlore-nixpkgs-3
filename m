From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rabbit MQ management UI is not accessing when running with nixos 17.09 + docker 17.09
Date: Thu, 19 Oct 2017 12:27:56 +0000
Message-ID: <30289.c337892010@nixpkgs.nixlore.dev>
In-Reply-To: <30289@nixpkgs.nixlore.dev>
References: <30289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30289#issuecomment-337892010
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I have this over and over:

```
Oct 19 08:24:51 nixus dockerd[1403]: time="2017-10-19T08:24:51.389484913-04:00" level=error msg="Failed to delete real server 10.255.0.4 for vip 10.255.0.3 fwmark 257 in sbox ingress (ingress
): no such process"
Oct 19 08:24:51 nixus dockerd[1403]: time="2017-10-19T08:24:51.389529167-04:00" level=error msg="Failed to delete service for vip 10.255.0.3 fwmark 257 in sbox ingress (ingress): no such proc
ess"
Oct 19 08:24:51 nixus dockerd[1403]: time="2017-10-19T08:24:51-04:00" level=error msg="setting up rule failed, [-t mangle -D OUTPUT -d 10.255.0.3/32 -j MARK --set-mark 257]:  (iptables failed
: iptables --wait -t mangle -D OUTPUT -d 10.255.0.3/32 -j MARK --set-mark 257: iptables: No chain/target/match by that name.
Oct 19 08:24:51 nixus dockerd[1403]:  (exit status 1))"
Oct 19 08:24:51 nixus dockerd[1403]: time="2017-10-19T08:24:51.446991045-04:00" level=error msg="Failed to delete firewall mark rule in sbox ingress (ingress): reexec failed: exit status 5"
Oct 19 08:24:51 nixus dockerd[1403]: time="2017-10-19T08:24:51.542001034-04:00" level=error msg="failed removing service binding for 2af4235f16876d373eddae9449189a3b35e011c8340a9ec1870db0b42a
9ff027 epRec:{rabbit.1.lfdil0zokeud3fa6u0zt0f1yp rabbit kf38e3f4mxlu6i35rzdukip46 10.0.0.2 10.0.0.3 [] [] [e23a8d00aeb4]} err:network u6de2anic31s6g51g9cnzdzl7 not found"
Oct 19 08:24:55 nixus dockerd[1403]: time="2017-10-19T08:24:55.848672427-04:00" level=info msg="No non-localhost DNS nameservers are left in resolv.conf. Using default external servers: [name
server 8.8.8.8 nameserver 8.8.4.4]"
Oct 19 08:24:55 nixus dockerd[1403]: time="2017-10-19T08:24:55.848698723-04:00" level=info msg="IPv6 enabled; Adding default IPv6 external servers: [nameserver 2001:4860:4860::8888 nameserver
 2001:4860:4860::8844]"
Oct 19 08:24:56 nixus dockerd[1403]: /usr/local/bin/docker-entrypoint.sh: line 401: exec: --: invalid option
Oct 19 08:24:56 nixus dockerd[1403]: exec: usage: exec [-cl] [-a name] [command [arguments ...]] [redirection ...]
Oct 19 08:24:56 nixus dockerd[1403]: time="2017-10-19T08:24:56-04:00" level=error msg="setting up rule failed, [-t nat -A POSTROUTING -m ipvs --ipvs -d 10.0.0.0/24 -j SNAT --to-source 10.0.0.
3]:  (iptables failed: iptables --wait -t nat -A POSTROUTING -m ipvs --ipvs -d 10.0.0.0/24 -j SNAT --to-source 10.0.0.3: iptables: No chain/target/match by that name.
Oct 19 08:24:56 nixus dockerd[1403]:  (exit status 1))"
```
