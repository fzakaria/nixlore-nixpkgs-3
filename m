From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build murmur_git
Date: Sat, 23 Dec 2017 04:29:33 +0000
Message-ID: <24383.c353706342@nixpkgs.nixlore.dev>
In-Reply-To: <24383@nixpkgs.nixlore.dev>
References: <24383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24383#issuecomment-353706342
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed somewhere in #24605:

```
$ nix-build ~/Projects/nixpkgs/ -A phpPackages.xdebug
these paths will be fetched (0.09 MiB download, 0.29 MiB unpacked):
  /nix/store/i487cs3s49rl0qda5hf74lpy5spq5z9r-php-xdebug-2.5.0
fetching path ‘/nix/store/i487cs3s49rl0qda5hf74lpy5spq5z9r-php-xdebug-2.5.0’...

*** Downloading ‘https://cache.nixos.org/nar/0nlzyhdb1ymqi74v3xx37y0rixf9mrwr7zl2360jlf5h4x0a2q1s.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/i487cs3s49rl0qda5hf74lpy5spq5z9r-php-xdebug-2.5.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 96028  100 96028    0     0  96028      0  0:00:01 --:--:--  0:00:01  123k

/nix/store/i487cs3s49rl0qda5hf74lpy5spq5z9r-php-xdebug-2.5.0
$ nix-build ~/Projects/nixpkgs/ -A murmur_git
these paths will be fetched (13.34 MiB download, 118.66 MiB unpacked):
  /nix/store/1n7m6h6phhcipbnwqsyy7zsjbb3mqgyj-pcre16-8.41-dev
  /nix/store/2c6k1k4qw6zk0y9hkm5xi5nr1k13gzbw-qtbase-5.6.3
  /nix/store/58w1jwyg1fqaw61rb7f2kh7dnwgmrmh3-pcre16-8.41
  /nix/store/b9p816r7malwhqx0fla3r9qq8wy0k3y7-avahi-0.7
  /nix/store/fkpsqdj6m3qblz0hxkalkwi0mh9f581b-pcre16-8.41-bin
  /nix/store/fxbkawv66v6j1r487j1lwm7pc5divbij-qtbase-5.6.3-dev
  /nix/store/g9l0l8xbc8nsppr52m63cjhl2a5x1mfw-mariadb-client-10.1.28-bin
  /nix/store/gd1vxrzjksqrnjwmp7w1h6dhhww96kqr-qtbase-5.6.3-bin
  /nix/store/p0xdwcvm5nz7y4kqbgbpz78y316pjxng-murmur-2017-05-25
  /nix/store/zgmdvp2919lc7l0lzfxijw2na28rfw4l-mariadb-client-10.1.28-dev
fetching path ‘/nix/store/b9p816r7malwhqx0fla3r9qq8wy0k3y7-avahi-0.7’...
fetching path ‘/nix/store/g9l0l8xbc8nsppr52m63cjhl2a5x1mfw-mariadb-client-10.1.28-bin’...
fetching path ‘/nix/store/58w1jwyg1fqaw61rb7f2kh7dnwgmrmh3-pcre16-8.41’...

*** Downloading ‘https://cache.nixos.org/nar/0d2h60aqi2f35s3y4rv2i96jpwks76r1hxpwy5wp4psrlzkf9izx.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/58w1jwyg1fqaw61rb7f2kh7dnwgmrmh3-pcre16-8.41’...

*** Downloading ‘https://cache.nixos.org/nar/02kbrbm9dawf9wdd3502axv3zrpqgrnd90i4m5niwlg1hb1j2ma5.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/g9l0l8xbc8nsppr52m63cjhl2a5x1mfw-mariadb-client-10.1.28-bin’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/1n1s9gyw7ccy6sjjar5qyidla3pkvhgs6pd66fwxm19xhwxl5ngp.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/b9p816r7malwhqx0fla3r9qq8wy0k3y7-avahi-0.7’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  144k  100  144k    0     0   144k      0  0:00:01 --:--:--  0:00:01  376k

fetching path ‘/nix/store/fkpsqdj6m3qblz0hxkalkwi0mh9f581b-pcre16-8.41-bin’...
fetching path ‘/nix/store/2c6k1k4qw6zk0y9hkm5xi5nr1k13gzbw-qtbase-5.6.3’...
100  351k  100  351k    0     0   351k      0  0:00:01 --:--:--  0:00:01  579k


*** Downloading ‘https://cache.nixos.org/nar/1829j7kl307jb5kvpwarl3n3kpw810jgjbfbxjjlhhjxa48qxs0p.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/2c6k1k4qw6zk0y9hkm5xi5nr1k13gzbw-qtbase-5.6.3’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/1z9qw1whjw3i90yrc6higpqd19gsj5hjfk9zs3dap3yr3k4ld4pn.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/fkpsqdj6m3qblz0hxkalkwi0mh9f581b-pcre16-8.41-bin’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 46816  100 46816    0     0  46816      0  0:00:01 --:--:--  0:00:01  138k

fetching path ‘/nix/store/1n7m6h6phhcipbnwqsyy7zsjbb3mqgyj-pcre16-8.41-dev’...
100 1884k  100 1884k    0     0  1884k      0  0:00:01  0:00:01 --:--:-- 1118k

fetching path ‘/nix/store/zgmdvp2919lc7l0lzfxijw2na28rfw4l-mariadb-client-10.1.28-dev’...
 57 6347k   57 3679k    0     0  3679k      0  0:00:01  0:00:01 --:--:-- 2196k
*** Downloading ‘https://cache.nixos.org/nar/1778lb4p8n0agsban3g50jh0pl9hw6zy8fr9s2zqrphl0iixv37a.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/1n7m6h6phhcipbnwqsyy7zsjbb3mqgyj-pcre16-8.41-dev’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  7944  100  7944    0     0   7944      0  0:00:01 --:--:--  0:00:01 26217


*** Downloading ‘https://cache.nixos.org/nar/0j00kbp5nllqmn8a3mndmzl60184vds7nzd3nmmnbnds4n2ka65w.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/zgmdvp2919lc7l0lzfxijw2na28rfw4l-mariadb-client-10.1.28-dev’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 6347k  100 6347k    0     0  3173k      0  0:00:02  0:00:02 --:--:-- 2519k
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
fetching path ‘/nix/store/gd1vxrzjksqrnjwmp7w1h6dhhww96kqr-qtbase-5.6.3-bin’...
100  201k  100  201k    0     0   201k      0  0:00:01 --:--:--  0:00:01  435k


*** Downloading ‘https://cache.nixos.org/nar/0imv83jmy13jqy3jxghnqkb9gr0m11j3qadjz80s64p7hnwf6g1f.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/gd1vxrzjksqrnjwmp7w1h6dhhww96kqr-qtbase-5.6.3-bin’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  399k  100  399k    0     0   399k      0  0:00:01 --:--:--  0:00:01  894k

fetching path ‘/nix/store/fxbkawv66v6j1r487j1lwm7pc5divbij-qtbase-5.6.3-dev’...

*** Downloading ‘https://cache.nixos.org/nar/1h78cndsvgypimqnfb6sydysw0x9m7mf11vz781svpxzm4q8z37s.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/fxbkawv66v6j1r487j1lwm7pc5divbij-qtbase-5.6.3-dev’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 3867k  100 3867k    0     0  1289k      0  0:00:03  0:00:03 --:--:-- 1276k

fetching path ‘/nix/store/p0xdwcvm5nz7y4kqbgbpz78y316pjxng-murmur-2017-05-25’...

*** Downloading ‘https://cache.nixos.org/nar/1l8lh2phh1za6a6bpb83avypi7p6z7h1mlrhxjqjn4c5c2jigbvk.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/p0xdwcvm5nz7y4kqbgbpz78y316pjxng-murmur-2017-05-25’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  412k  100  412k    0     0   412k      0  0:00:01  0:00:01 --:--:--  294k

/nix/store/p0xdwcvm5nz7y4kqbgbpz78y316pjxng-murmur-2017-05-25
```
