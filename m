From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: init at 12.1
Date: Sat, 21 Apr 2018 16:09:33 +0000
Message-ID: <39295.c383309338@nixpkgs.nixlore.dev>
In-Reply-To: <39295@nixpkgs.nixlore.dev>
References: <39295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39295#issuecomment-383309338
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks as if those libraries don't exist in boost 1.66, only in other versions:

```
$ nix-locate boost_date_time
boost.out                                             0 s /nix/store/jyqzqqlz6xflv17k96m10qh8r8625274-boost-1.65.1/lib/libboost_date_time.so
boost.out                                        93,528 x /nix/store/jyqzqqlz6xflv17k96m10qh8r8625274-boost-1.65.1/lib/libboost_date_time.so.1.65.1
boost159.out                                          0 s /nix/store/wxxbx95qx911zmid07my7l6ng9272lyp-boost-1.59.0/lib/libboost_date_time.so
boost159.out                                     97,496 x /nix/store/wxxbx95qx911zmid07my7l6ng9272lyp-boost-1.59.0/lib/libboost_date_time.so.1.59.0
boost164.out                                          0 s /nix/store/xkbgk23p15fbng3594wl9mj2951jayjs-boost-1.64.0/lib/libboost_date_time.so
boost164.out                                     93,344 x /nix/store/xkbgk23p15fbng3594wl9mj2951jayjs-boost-1.64.0/lib/libboost_date_time.so.1.64.0
boost155.out                                          0 s /nix/store/g9cnchkmqn0ad4qh2rnnj27fr8yggndh-boost-1.55.0/lib/libboost_date_time.so
boost155.out                                     97,256 x /nix/store/g9cnchkmqn0ad4qh2rnnj27fr8yggndh-boost-1.55.0/lib/libboost_date_time.so.1.55.0
boost160.out                                          0 s /nix/store/dwnn9wpzcqph9337bv7k59b1q28zxxh0-boost-1.60.0/lib/libboost_date_time.so
boost160.out                                     93,272 x /nix/store/dwnn9wpzcqph9337bv7k59b1q28zxxh0-boost-1.60.0/lib/libboost_date_time.so.1.60.0
boost162.out                                          0 s /nix/store/argiiirlbch51dnmv9jagc9741fridmq-boost-1.62.0/lib/libboost_date_time.so
boost162.out                                     93,272 x /nix/store/argiiirlbch51dnmv9jagc9741fridmq-boost-1.62.0/lib/libboost_date_time.so.1.62.0
boost163.out                                          0 s /nix/store/012czf6nbqqk3mjyd4qz39nwv9lqfq5i-boost-1.63.0/lib/libboost_date_time.so
boost163.out                                     93,344 x /nix/store/012czf6nbqqk3mjyd4qz39nwv9lqfq5i-boost-1.63.0/lib/libboost_date_time.so.1.63.0
python36Packages.boost.out                            0 s /nix/store/g2ia26w0y81jhb83950ggflqiw7bmgjr-boost-1.65.1/lib/libboost_date_time.so
python36Packages.boost.out                       93,528 x /nix/store/g2ia26w0y81jhb83950ggflqiw7bmgjr-boost-1.65.1/lib/libboost_date_time.so.1.65.1
autoconf-archive.out                              4,510 r /nix/store/6hskp2vbvvbz2lz5cvvp6wj9yz9gmxip-autoconf-archive-2017.03.21/share/aclocal/ax_boost_date_time.m4
```

However, build requires boost 1.66, it raises an error otherwise..
