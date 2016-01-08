From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: strange nix-shell output at system upgrading time
Date: Fri, 08 Jan 2016 15:58:09 +0000
Message-ID: <12239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12239
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce:
- Open `urxvt` window
- Run `sudo nixos-rebuild switch --upgrade` there
- Open different one `urxvt` window
- Run `nix-shell --run 'zsh'` here

What expected:
- Get shell with development environment (for Rails project in this case)

Actually got: 
- Strange output similar to upgrading
- Delay
- Actually (at last) development environment shell

```
these paths will be fetched (37.06 MiB download, 205.58 MiB unpacked):
  /nix/store/003s2z88wm76n2996j53ak6saifvr7c4-rubygems-2.4.1
  /nix/store/092bbna8rmym05rsm9lbkj7ivvhl0xy9-ruby-2.2.3-p0-bundler-2015-01-11
  /nix/store/3q0y8dzdr5a09n4rzwxhc8y0mb29n49l-python-2.7.11
  /nix/store/4c3nj9jrwfw55lgjflk2m6j9xjzabamz-ruby-2.2.2-p0
  /nix/store/8yvpyka1b0nn8h0pws5ggvr6sdjmjvig-postgresql-9.4.5-doc
  /nix/store/9yb4fwazxdvzmb6jyx47j4q17m0mffkl-libyaml-0.1.6
  /nix/store/aq0sasfdsnggdgb6q1jcz636949x3sni-libffi-3.2.1
  /nix/store/awbfmvykr5qcp60qk05g98wvhlydakk1-libossp-uuid-1.6.2
  /nix/store/bxm7pwll70ryl6by1frh2xiiwk2k58ig-libuv-1.7.5
  /nix/store/f2q7mgqin7rs3xfpq1g5lgv7m8g1yfwz-openssl-1.0.2e
  /nix/store/h1b96jv7k3i9lswhi901rrr6jpcxfz2p-http-parser-2.5.0
  /nix/store/jia5sqf5crjgkqlq9bwk27i6bc3nggdp-readline-6.3p08
  /nix/store/jrdvjvf0w9nclw7b4k0pdfkljw78ijgk-postgresql-9.4.5
  /nix/store/mabjn1pq8api0qrr3dzk2b1bcl7ay6dm-ncurses-5.9
  /nix/store/rnkzyn43ygf3pwbx9rldg839fqi9wsld-bash-4.3-p42-doc
  /nix/store/s2msspns2mrl4gz6xyc72x03rm844vr3-openssl-1.0.1q-man
  /nix/store/vk13mnlwwsywj4ay0a0p04qalhl26ays-nodejs-4.2.3
  /nix/store/wpbb269yb65xp3sc5c4cr21z7jcxn65d-groff-1.22.3
  /nix/store/xcxc980iblz042jgj8nbdams0jalw747-ruby-2.2.3-p0
  /nix/store/ysw9jsj6piiir8v1kayisnlib6zsb0yp-gdbm-1.11
fetching path ‘/nix/store/rnkzyn43ygf3pwbx9rldg839fqi9wsld-bash-4.3-p42-doc’...
fetching path ‘/nix/store/s2msspns2mrl4gz6xyc72x03rm844vr3-openssl-1.0.1q-man’...
fetching path ‘/nix/store/8yvpyka1b0nn8h0pws5ggvr6sdjmjvig-postgresql-9.4.5-doc’...
fetching path ‘/nix/store/ysw9jsj6piiir8v1kayisnlib6zsb0yp-gdbm-1.11’...
fetching path ‘/nix/store/wpbb269yb65xp3sc5c4cr21z7jcxn65d-groff-1.22.3’...
fetching path ‘/nix/store/h1b96jv7k3i9lswhi901rrr6jpcxfz2p-http-parser-2.5.0’...
fetching path ‘/nix/store/aq0sasfdsnggdgb6q1jcz636949x3sni-libffi-3.2.1’...
fetching path ‘/nix/store/awbfmvykr5qcp60qk05g98wvhlydakk1-libossp-uuid-1.6.2’...
fetching path ‘/nix/store/bxm7pwll70ryl6by1frh2xiiwk2k58ig-libuv-1.7.5’...

*** Downloading ‘https://cache.nixos.org/nar/024pc2ir4xg0kd2ikv1wpwyzz14bfp4cqr30qfdlzq89zs9c5vjb.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/rnkzyn43ygf3pwbx9rldg839fqi9wsld-bash-4.3-p42-doc’...

*** Downloading ‘https://cache.nixos.org/nar/0paqz9hwbrnzl341spshbi16dg0zb7jhcm8c4k6mf6apxq5d200l.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/8yvpyka1b0nn8h0pws5ggvr6sdjmjvig-postgresql-9.4.5-doc’...

*** Downloading ‘https://cache.nixos.org/nar/0disdvxgvx36gdsir223q91790kjdf0jmf4z17f4a3yvcmk7hd80.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/ysw9jsj6piiir8v1kayisnlib6zsb0yp-gdbm-1.11’...

*** Downloading ‘https://cache.nixos.org/nar/1i2zj7qr0q93xjmy6j496fn3zlbzvf12fnfvn5q4qqw8q58qqlrz.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/wpbb269yb65xp3sc5c4cr21z7jcxn65d-groff-1.22.3’...

*** Downloading ‘https://cache.nixos.org/nar/1kz3wxwpc3qsgx083ag4ax1i27ipibwdyqc6fnyqnhmirxxfzw29.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/h1b96jv7k3i9lswhi901rrr6jpcxfz2p-http-parser-2.5.0’...

*** Downloading ‘https://cache.nixos.org/nar/1sqvni9kpgzh910jdy1q01zswqjn67sjqdrvgmipxmaxzwdrv2vd.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/awbfmvykr5qcp60qk05g98wvhlydakk1-libossp-uuid-1.6.2’...

*** Downloading ‘https://cache.nixos.org/nar/0ag1gpvcwgkc9p0z8lbqw76csci69v6i0i0y4dfdpi33232pihk2.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/aq0sasfdsnggdgb6q1jcz636949x3sni-libffi-3.2.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0       % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0 0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xfer  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0d  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/0d24q77rcpk4kz01wnslwcbr052cmj5n2gx8wl869ji3csdwqqb2.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/s2msspns2mrl4gz6xyc72x03rm844vr3-openssl-1.0.1q-man’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/1zbl8g0avsgxfbklfkwpwcqb8pma0b2v2ymzic344jnsr6k27x9v.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/bxm7pwll70ryl6by1frh2xiiwk2k58ig-libuv-1.7.5’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 32116  100 32116    0     0  38835      0 --:--:-- --:--:-- --:--:-- 38834

fetching path ‘/nix/store/9yb4fwazxdvzmb6jyx47j4q17m0mffkl-libyaml-0.1.6’...
100 69420  100 69420    0     0  84716      0 --:--:-- --:--:-- --:--:-- 84658

fetching path ‘/nix/store/mabjn1pq8api0qrr3dzk2b1bcl7ay6dm-ncurses-5.9’...

*** Downloading ‘https://cache.nixos.org/nar/1d5lv5h7az249ggp50csml3drjf2wksblbflk25lbf8lb8yby9z3.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/9yb4fwazxdvzmb6jyx47j4q17m0mffkl-libyaml-0.1.6’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/1havy46vl4sp86zc2ylv82lrfzilx9nzxqzcncg28qhdccm74fr2.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/mabjn1pq8api0qrr3dzk2b1bcl7ay6dm-ncurses-5.9’...
 41 41484   41 17040    0     0  17304      0  0:00:02 --:--:--  0:00:02 17299  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 41484  100 41484    0     0  34797      0  0:00:01  0:00:01 --:--:-- 34831

fetching path ‘/nix/store/f2q7mgqin7rs3xfpq1g5lgv7m8g1yfwz-openssl-1.0.2e’...

*** Downloading ‘https://cache.nixos.org/nar/0vmslchxsnb49ghnbrgai211343dc3pmmjj7nbsckilpkgkvhv0l.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/f2q7mgqin7rs3xfpq1g5lgv7m8g1yfwz-openssl-1.0.2e’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  126k  100  126k    0     0  88517      0  0:00:01  0:00:01 --:--:-- 88597

fetching path ‘/nix/store/3q0y8dzdr5a09n4rzwxhc8y0mb29n49l-python-2.7.11’...
100 18620  100 18620    0     0  12038      0  0:00:01  0:00:01 --:--:-- 12059


*** Downloading ‘https://cache.nixos.org/nar/0bwh248fq0fkclhrywqhiwmpbqixm95nlg1aqrz1wzb7hjhjp3am.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/3q0y8dzdr5a09n4rzwxhc8y0mb29n49l-python-2.7.11’...
100 53188  100 53188    0     0  87256      0 --:--:-- --:--:-- --:--:-- 87336
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  255k  100  255k    0     0   156k      0  0:00:01  0:00:01 --:--:--  156k

100  745k  100  745k    0     0   156k      0  0:00:04  0:00:04 --:--:--  156k:00:09  139k

fetching path ‘/nix/store/jia5sqf5crjgkqlq9bwk27i6bc3nggdp-readline-6.3p08’...
100 1003k  100 1003k    0     0   165k      0  0:00:06  0:00:06 --:--:--  185k

100 1805k  100 1805k    0     0   195k      0  0:00:09  0:00:09 --:--:--  250k

100 2582k  100 2582k    0     0   242k      0  0:00:10  0:00:10 --:--:--  309k

 57 7439k   57 4303k    0     0   302k      0  0:00:24  0:00:14  0:00:10  426k
*** Downloading ‘https://cache.nixos.org/nar/0ya9vfrp6anj5j84b5p0bfnai8h8ka4sckqil47xym8pzqqk884j.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/jia5sqf5crjgkqlq9bwk27i6bc3nggdp-readline-6.3p08’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  204k  100  204k    0     0   107k      0  0:00:01  0:00:01 --:--:--  107k

fetching path ‘/nix/store/jrdvjvf0w9nclw7b4k0pdfkljw78ijgk-postgresql-9.4.5’...
fetching path ‘/nix/store/4c3nj9jrwfw55lgjflk2m6j9xjzabamz-ruby-2.2.2-p0’...
fetching path ‘/nix/store/xcxc980iblz042jgj8nbdams0jalw747-ruby-2.2.3-p0’...

*** Downloading ‘https://cache.nixos.org/nar/0jdysj4zblm6l7g61x36jpxn6jq1fm60f5p3y2h8wbysjnm4ryvn.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/jrdvjvf0w9nclw7b4k0pdfkljw78ijgk-postgresql-9.4.5’...

*** Downloading ‘https://cache.nixos.org/nar/0x5kxb0hc62k5vyf90b9k843dmzax77910rbxgw0sm4iygdf22c8.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/4c3nj9jrwfw55lgjflk2m6j9xjzabamz-ruby-2.2.2-p0’...

*** Downloading ‘https://cache.nixos.org/nar/0hp1fnsi7vbzs1yqyrba3pv8c4kwzgd3lp9m0kmim26a68vqxrkg.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/xcxc980iblz042jgj8nbdams0jalw747-ruby-2.2.3-p0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 7439k  100 7439k    0     0   271k      0  0:00:27  0:00:27 --:--:--  200k

fetching path ‘/nix/store/vk13mnlwwsywj4ay0a0p04qalhl26ays-nodejs-4.2.3’...
 67 5990k   67 4056k    0     0   244k      0  0:00:24  0:00:16  0:00:08  257k
*** Downloading ‘https://cache.nixos.org/nar/0ii531sc7qrhkzr71ab57g2zawbkg76n2ziy43wsalfzm2g0fpik.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/vk13mnlwwsywj4ay0a0p04qalhl26ays-nodejs-4.2.3’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 4865k  100 4865k    0     0   215k      0  0:00:22  0:00:22 --:--:--  222k

100 5990k  100 5990k    0     0   252k      0  0:00:23  0:00:23 --:--:--  275k

 55 4544k   55 2521k    0     0   274k      0  0:00:16  0:00:09  0:00:07  331kfetching path ‘/nix/store/003s2z88wm76n2996j53ak6saifvr7c4-rubygems-2.4.1’...
100 5986k  100 5986k    0     0   219k      0  0:00:27  0:00:27 --:--:--  403k

100 4544k  100 4544k    0     0   342k      0  0:00:13  0:00:13 --:--:--  496k

 56 1614k   56  917k    0     0  13558      0  0:02:01  0:01:09  0:00:52 21787
*** Downloading ‘https://cache.nixos.org/nar/15863w4rk62wjp6iqbrd6x85rdgvvd7p1hg15qxrpv6ihly2qm8j.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/003s2z88wm76n2996j53ak6saifvr7c4-rubygems-2.4.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  172k  100  172k    0     0   135k      0  0:00:01  0:00:01 --:--:--  135k

fetching path ‘/nix/store/092bbna8rmym05rsm9lbkj7ivvhl0xy9-ruby-2.2.3-p0-bundler-2015-01-11’...

*** Downloading ‘https://cache.nixos.org/nar/0limzzhvhdywcx238kdchxib8gi189jrmy1qd8gbzz850w002a40.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/092bbna8rmym05rsm9lbkj7ivvhl0xy9-ruby-2.2.3-p0-bundler-2015-01-11’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  398k  100  398k    0     0   232k      0  0:00:01  0:00:01 --:--:--  232k

100 1614k  100 1614k    0     0  21828      0  0:01:15  0:01:15 --:--:--  124k

server starting
sh: /home/netsu/Projects/Rapi/log/pg.log: No such file or directory
project >
```

Main question: is it correct behavior, or I miss something?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12239
