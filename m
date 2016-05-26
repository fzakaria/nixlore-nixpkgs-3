From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zerotier-one: crashing on master
Date: Thu, 26 May 2016 20:23:23 +0000
Message-ID: <15438.c221983739@nixpkgs.nixlore.dev>
In-Reply-To: <15438@nixpkgs.nixlore.dev>
References: <15438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15438#issuecomment-221983739
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
#0  0x000055555555bc1d in LZ4_decompress_safe ()
#1  0x00005555555b2698 in ZeroTier::Packet::uncompress() ()
#2  0x000055555558b755 in ZeroTier::IncomingPacket::tryDecode(ZeroTier::RuntimeEnvironment const*, bool) ()
#3  0x00005555555c7f2c in ZeroTier::Switch::_handleRemotePacketHead(ZeroTier::InetAddress const&, ZeroTier::InetAddress const&, void const*, unsigned int) ()
#4  0x00005555555c8724 in ZeroTier::Switch::onRemotePacket(ZeroTier::InetAddress const&, ZeroTier::InetAddress const&, void const*, unsigned int) ()
#5  0x00005555555a268b in ZeroTier::Node::processWirePacket(unsigned long, sockaddr_storage const*, sockaddr_storage const*, void const*, unsigned int, unsigned long volatile*) ()
#6  0x00005555555e7279 in ZeroTier::Phy<ZeroTier::(anonymous namespace)::OneServiceImpl*>::poll(unsigned long) ()
#7  0x00005555555ea327 in ZeroTier::(anonymous namespace)::OneServiceImpl::run() ()
#8  0x00005555555ef9cc in main ()
```
very strange...
