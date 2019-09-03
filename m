From: "xiorcale" <xiorcale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive.combined.scheme-full doesn't build on nixos-unstable
Date: Tue, 03 Sep 2019 18:02:50 +0000
Message-ID: <68018.c527571684@nixpkgs.nixlore.dev>
In-Reply-To: <68018@nixpkgs.nixlore.dev>
References: <68018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68018#issuecomment-527571684
X-GitHub-Login: xiorcale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mean something like this ?

output
```
sudo nixos-rebuild switch --upgrade
unpacking channels...
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/aihi1s4nq230v3lvxsnqm0kin830i77m-perl5.30.0-biber-2.12.drv
  /nix/store/i0dh9vwwy191gmiph63lzpvv72jlh7ks-texlive-combined-full-2018.drv
  /nix/store/bzcr505jpj3xpi22rhprzvjscqynys4p-system-path.drv
  /nix/store/4irs7479223694dx2giswnw36yr52bwk-set-environment.drv
  /nix/store/1hkgspamrkhry1crlacrp0nggv3c6wbi-etc-profile.drv
  /nix/store/46hpwhxvc7n313rx6wvgwiz74jihi2mv-unit-systemd-fsck-.service.drv
  /nix/store/7yildwy39fcs4dk09zhqqfk4mbz9p30y-unit-accounts-daemon.service.drv
  /nix/store/8q2byfr811yz41r9y7266lwsx2jxd60p-unit-polkit.service.drv
  /nix/store/f3266z3wcn7qmg85q82bd4wszwfl4lbr-dbus-1.drv
  /nix/store/c6h32vbdq483pkd02rx98zkz5xwg8ccc-unit-dbus.service.drv
  /nix/store/ck2cigxizxikn49gz0jwfi8q5y73pdf6-etc-zshenv.drv
  /nix/store/wg1al53gb6hqygr3j0lxi8zshbmg4wrf-unit-dbus.service.drv
  /nix/store/ls1hvbkprjizabsakbv2rclds67f5x7k-system-units.drv
  /nix/store/w52zhhsjywng58xxqw65n22anbx67ggr-user-units.drv
  /nix/store/cw8yqh5f53n76bpqy56jnkkzi7axrma9-etc.drv
  /nix/store/vgi8nlzwzx0apdghfb5wl1ka7dps615q-nixos-system-nixos-19.09pre191505.7d5375ebf4c.drv
building '/nix/store/aihi1s4nq230v3lvxsnqm0kin830i77m-perl5.30.0-biber-2.12.drv'...
unpacking sources
unpacking source archive /nix/store/37ccz7vnlqbvz0l0y9v21n0ry4kqxx79-texlive-biber.source-2.12/source/bibtex/biber/biblatex-biber.tar.gz
source root is biblatex-biber-2.12
setting SOURCE_DATE_EPOCH to timestamp 1540054558 of file biblatex-biber-2.12/visual.pl
patching sources
configuring
patching ./bin/biber...
no configure script, doing nothing
building
Created MYMETA.yml and MYMETA.json
Creating new 'Build' script for 'biblatex-biber' version '2.12'
Building biblatex-biber
running tests

#   Failed test 'Annotations - 1'
#   at t/annotations.t line 136.
# --- Got
# +++ Expected
# @@ -1,42 +1,42 @@
#  '    \\entry{ann1}{misc}{}
#        \\name{author}{3}{}{%
#          {{hash=89a9e5097e11e595700540379c9b3a6b}{%
#             family={Last1},
#             familyi={L\\bibinitperiod},
#             given={First1},
#             giveni={F\\bibinitperiod}}}%
#          {{hash=7475b6b7b3c24a2ac6bd4d146cdc74dc}{%
#             family={Last2},
#             familyi={L\\bibinitperiod},
#             given={First2},
#             giveni={F\\bibinitperiod}}}%
#          {{hash=fd3dffa06a5d1f89c512841df1ccf4d0}{%
#             family={Last3},
#             familyi={L\\bibinitperiod},
#             given={First3},
#             giveni={F\\bibinitperiod}}}%
#        }
#        \\list{language}{2}{%
#          {english}%
#          {french}%
#        }
#        \\strng{namehash}{90ae96c82de92e36949bc64254bbde0c}
#        \\strng{fullhash}{90ae96c82de92e36949bc64254bbde0c}
#        \\strng{bibnamehash}{90ae96c82de92e36949bc64254bbde0c}
#        \\strng{authorbibnamehash}{90ae96c82de92e36949bc64254bbde0c}
#        \\strng{authornamehash}{90ae96c82de92e36949bc64254bbde0c}
#        \\strng{authorfullhash}{90ae96c82de92e36949bc64254bbde0c}
#        \\field{extraname}{1}
#        \\field{sortinit}{L}
# -      \\field{sortinithash}{dad3efd0836470093a7b4a7bb756eb8c}
# +      \\field{sortinithash}{2c7981aaabc885868aba60f0c09ee20f}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{The Title}
#        \\annotation{field}{language}{default}{}{}{0}{ann4}
#        \\annotation{field}{title}{default}{}{}{0}{one, two}
#        \\annotation{item}{author}{default}{2}{}{0}{corresponding}
#        \\annotation{item}{language}{default}{1}{}{0}{ann1}
#        \\annotation{item}{language}{default}{2}{}{0}{ann2, ann3}
#        \\annotation{part}{author}{default}{1}{family}{0}{student}
#      \\endentry
#  '

#   Failed test 'Annotations - 2'
#   at t/annotations.t line 137.
# --- Got
# +++ Expected
# @@ -1,46 +1,46 @@
#  '    \\entry{ann2}{misc}{}
#        \\name{author}{3}{}{%
#          {{hash=89a9e5097e11e595700540379c9b3a6b}{%
#             family={Last1},
#             familyi={L\\bibinitperiod},
#             given={First1},
#             giveni={F\\bibinitperiod}}}%
#          {{hash=7475b6b7b3c24a2ac6bd4d146cdc74dc}{%
#             family={Last2},
#             familyi={L\\bibinitperiod},
#             given={First2},
#             giveni={F\\bibinitperiod}}}%
#          {{hash=fd3dffa06a5d1f89c512841df1ccf4d0}{%
#             family={Last3},
#             familyi={L\\bibinitperiod},
#             given={First3},
#             giveni={F\\bibinitperiod}}}%
#        }
#        \\list{language}{2}{%
#          {english}%
#          {french}%
#        }
#        \\strng{namehash}{90ae96c82de92e36949bc64254bbde0c}
#        \\strng{fullhash}{90ae96c82de92e36949bc64254bbde0c}
#        \\strng{bibnamehash}{90ae96c82de92e36949bc64254bbde0c}
#        \\strng{authorbibnamehash}{90ae96c82de92e36949bc64254bbde0c}
#        \\strng{authornamehash}{90ae96c82de92e36949bc64254bbde0c}
#        \\strng{authorfullhash}{90ae96c82de92e36949bc64254bbde0c}
#        \\field{extraname}{2}
#        \\field{sortinit}{L}
# -      \\field{sortinithash}{dad3efd0836470093a7b4a7bb756eb8c}
# +      \\field{sortinithash}{2c7981aaabc885868aba60f0c09ee20f}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{The Title}
#        \\annotation{field}{language}{alt}{}{}{0}{annz}
#        \\annotation{field}{language}{default}{}{}{0}{ann4}
#        \\annotation{field}{title}{default}{}{}{1}{one}
#        \\annotation{field}{title}{french}{}{}{1}{un}
#        \\annotation{item}{author}{default}{2}{}{0}{corresponding}
#        \\annotation{item}{language}{alt}{1}{}{0}{annx}
#        \\annotation{item}{language}{alt}{2}{}{1}{anny}
#        \\annotation{item}{language}{default}{1}{}{0}{ann1}
#        \\annotation{item}{language}{default}{2}{}{1}{ann2}
#        \\annotation{part}{author}{default}{1}{family}{1}{student}
#      \\endentry
#  '
# Looks like you failed 2 tests of 2.
t/annotations.t ...........
Dubious, test returned 2 (wstat 512, 0x200)
Failed 2/2 subtests

#   Failed test 'uniquelist 1'
#   at t/basic-misc.t line 112.
# --- Got
# +++ Expected
# @@ -1,34 +1,34 @@
#  '    \\entry{u1}{misc}{}
#        \\name{author}{4}{uniquelist=4}{%
#          {{uniquename=0,uniquepart=base,hash=e1faffb3e614e6c2fba74296962386b7}{%
#             family={AAA},
#             familyi={A\\bibinitperiod}}}%
#          {{uniquename=0,uniquepart=base,hash=2bb225f0ba9a58930757a868ed57d9a3}{%
#             family={BBB},
#             familyi={B\\bibinitperiod}}}%
#          {{uniquename=0,uniquepart=base,hash=defb99e69a9f1f6e06f15006b1f166ae}{%
#             family={CCC},
#             familyi={C\\bibinitperiod}}}%
#          {{uniquename=0,uniquepart=base,hash=45054f47ac3305a2a33e9bcceadff712}{%
#             family={DDD},
#             familyi={D\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{b78abdc838d79b6576f2ed0021642766}
#        \\strng{fullhash}{b78abdc838d79b6576f2ed0021642766}
#        \\strng{bibnamehash}{b78abdc838d79b6576f2ed0021642766}
#        \\strng{authorbibnamehash}{b78abdc838d79b6576f2ed0021642766}
#        \\strng{authornamehash}{b78abdc838d79b6576f2ed0021642766}
#        \\strng{authorfullhash}{b78abdc838d79b6576f2ed0021642766}
#        \\field{labelalpha}{AAA\\textbf{+}00}
#        \\field{sortinit}{A}
# -      \\field{sortinithash}{a3dcedd53b04d1adfd5ac303ecd5e6fa}
# +      \\field{sortinithash}{d77c7cdd82ff690d4c3ef13216f92f0b}
#        \\true{singletitle}
#        \\true{uniquework}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{note}{0}
#        \\field{title}{A title}
#        \\field{year}{2000}
#        \\field{dateera}{ce}
#      \\endentry
#  '

#   Failed test 'bbl entry with maths in title 1'
#   at t/basic-misc.t line 568.
# --- Got
# +++ Expected
# @@ -1,29 +1,29 @@
#  '    \\entry{t1}{misc}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=858fcf9483ec29b7707a7dda2dde7a6f}{%
#             family={Brown},
#             familyi={B\\bibinitperiod},
#             given={Bill},
#             giveni={B\\bibinitperiod},
#             givenun=0}}%
#        }
#        \\strng{namehash}{858fcf9483ec29b7707a7dda2dde7a6f}
#        \\strng{fullhash}{858fcf9483ec29b7707a7dda2dde7a6f}
#        \\strng{bibnamehash}{858fcf9483ec29b7707a7dda2dde7a6f}
#        \\strng{authorbibnamehash}{858fcf9483ec29b7707a7dda2dde7a6f}
#        \\strng{authornamehash}{858fcf9483ec29b7707a7dda2dde7a6f}
#        \\strng{authorfullhash}{858fcf9483ec29b7707a7dda2dde7a6f}
#        \\field{extraname}{1}
#        \\field{labelalpha}{Bro92}
#        \\field{sortinit}{B}
# -      \\field{sortinithash}{8de16967003c7207dae369d874f1456e}
# +      \\field{sortinithash}{276475738cc058478c1677046f857703}
#        \\true{uniquework}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{10\\% of [100] and 90% of $Normal_2$ | \\& # things {$^{3}$}}
#        \\field{year}{1992}
#        \\field{pages}{100\\bibrangedash}
#        \\range{pages}{-1}
#        \\keyw{primary,something,somethingelse}
#      \\endentry
#  '

#   Failed test 'bbl entry with maths in title 2'
#   at t/basic-misc.t line 573.
# --- Got
# +++ Expected
# @@ -1,28 +1,28 @@
#  '    \\entry{t2}{misc}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=858fcf9483ec29b7707a7dda2dde7a6f}{%
#             family={Brown},
#             familyi={B\\bibinitperiod},
#             given={Bill},
#             giveni={B\\bibinitperiod},
#             givenun=0}}%
#        }
#        \\strng{namehash}{858fcf9483ec29b7707a7dda2dde7a6f}
#        \\strng{fullhash}{858fcf9483ec29b7707a7dda2dde7a6f}
#        \\strng{bibnamehash}{858fcf9483ec29b7707a7dda2dde7a6f}
#        \\strng{authorbibnamehash}{858fcf9483ec29b7707a7dda2dde7a6f}
#        \\strng{authornamehash}{858fcf9483ec29b7707a7dda2dde7a6f}
#        \\strng{authorfullhash}{858fcf9483ec29b7707a7dda2dde7a6f}
#        \\field{extraname}{2}
#        \\field{labelalpha}{Bro94}
#        \\field{sortinit}{B}
# -      \\field{sortinithash}{8de16967003c7207dae369d874f1456e}
# +      \\field{sortinithash}{276475738cc058478c1677046f857703}
#        \\true{uniquework}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{Signs of W$\\frac{o}{a}$nder}
#        \\field{year}{1994}
#        \\field{pages}{100\\bibrangedash 108}
#        \\range{pages}{9}
#      \\endentry
#  '

#   Failed test 'bbl with > maxcitenames'
#   at t/basic-misc.t line 576.
# --- Got
# +++ Expected
# @@ -1,116 +1,116 @@
#  '    \\entry{murray}{article}{}
#        \\name{author}{14}{}{%
#          {{uniquename=0,uniquepart=base,hash=1c180cd8a2042c60a0f1dda22e34794a}{%
#             family={Hostetler},
#             familyi={H\\bibinitperiod},
#             given={Michael\\bibnamedelima J.},
#             giveni={M\\bibinitperiod\\bibinitdelim J\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=2030d395cebb15e0da06bd52f115049e}{%
#             family={Wingate},
#             familyi={W\\bibinitperiod},
#             given={Julia\\bibnamedelima E.},
#             giveni={J\\bibinitperiod\\bibinitdelim E\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=76100791c221471771c6bf1dbbc0975d}{%
#             family={Zhong},
#             familyi={Z\\bibinitperiod},
#             given={Chuan-Jian},
#             giveni={C\\bibinithyphendelim J\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=06d5aa45c5c29069024ba0cdd1d32ead}{%
#             family={Harris},
#             familyi={H\\bibinitperiod},
#             given={Jay\\bibnamedelima E.},
#             giveni={J\\bibinitperiod\\bibinitdelim E\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=e9020055de8cefbc4a22aa3232d3fbab}{%
#             family={Vachet},
#             familyi={V\\bibinitperiod},
#             given={Richard\\bibnamedelima W.},
#             giveni={R\\bibinitperiod\\bibinitdelim W\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=7e4f8edb775a146bcbbeeafed50a0360}{%
#             family={Clark},
#             familyi={C\\bibinitperiod},
#             given={Michael\\bibnamedelima R.},
#             giveni={M\\bibinitperiod\\bibinitdelim R\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=835e54469f856c3fcb684033251ee209}{%
#             family={Londono},
#             familyi={L\\bibinitperiod},
#             given={J.\\bibnamedelimi David},
#             giveni={J\\bibinitperiod\\bibinitdelim D\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=c36de3411f9881a05ab58a3db9a5b945}{%
#             family={Green},
#             familyi={G\\bibinitperiod},
#             given={Stephen\\bibnamedelima J.},
#             giveni={S\\bibinitperiod\\bibinitdelim J\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=aed4e73d98e6c7b39ce8dd8daeec0702}{%
#             family={Stokes},
#             familyi={S\\bibinitperiod},
#             given={Jennifer\\bibnamedelima J.},
#             giveni={J\\bibinitperiod\\bibinitdelim J\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=13e766e053b44242f97acf0b776df72b}{%
#             family={Wignall},
#             familyi={W\\bibinitperiod},
#             given={George\\bibnamedelima D.},
#             giveni={G\\bibinitperiod\\bibinitdelim D\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=9a1aea8c8c5706554440d568ccbc0850}{%
#             family={Glish},
#             familyi={G\\bibinitperiod},
#             given={Gary\\bibnamedelima L.},
#             giveni={G\\bibinitperiod\\bibinitdelim L\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=ab2f6cef185e0b8cc0360f2fd84bcb3f}{%
#             family={Porter},
#             familyi={P\\bibinitperiod},
#             given={Marc\\bibnamedelima D.},
#             giveni={M\\bibinitperiod\\bibinitdelim D\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=84f346653233f1532a42873769dd6553}{%
#             family={Evans},
#             familyi={E\\bibinitperiod},
#             given={Neal\\bibnamedelima D.},
#             giveni={N\\bibinitperiod\\bibinitdelim D\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=ea266d9882f073db41b2567f03c3da5c}{%
#             family={Murray},
#             familyi={M\\bibinitperiod},
#             given={Royce\\bibnamedelima W.},
#             giveni={R\\bibinitperiod\\bibinitdelim W\\bibinitperiod},
#             givenun=0}}%
#        }
#        \\strng{namehash}{0c2086c92b65b24b0fb04b9462cf6c00}
#        \\strng{fullhash}{1572cc3fd324f560e5e71d041a6bd764}
#        \\strng{bibnamehash}{132c55db0f03fae26126bc20d94cd834}
#        \\strng{authorbibnamehash}{132c55db0f03fae26126bc20d94cd834}
#        \\strng{authornamehash}{0c2086c92b65b24b0fb04b9462cf6c00}
#        \\strng{authorfullhash}{1572cc3fd324f560e5e71d041a6bd764}
#        \\field{labelalpha}{Hos\\textbf{+}98}
#        \\field{sortinit}{H}
# -      \\field{sortinithash}{6db6145dae8dc9e1271a8d556090b50a}
# +      \\field{sortinithash}{5f15a7bc777ad49ff15aa4d2831b1681}
#        \\true{singletitle}
#        \\true{uniquework}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{shorttitle}
#        \\field{annotation}{An \\texttt{article} entry with \\arabic{author} authors. By default, long author and editor lists are automatically truncated. This is configurable}
#        \\field{indextitle}{Alkanethiolate gold cluster molecules}
#        \\field{journaltitle}{Langmuir}
#        \\field{langid}{english}
#        \\field{langidopts}{variant=american}
#        \\field{number}{1}
#        \\field{shorttitle}{Alkanethiolate gold cluster molecules}
#        \\field{subtitle}{Core and monolayer properties as a function of core size}
#        \\field{title}{Alkanethiolate gold cluster molecules with core diameters from 1.5 to 5.2~nm}
#        \\field{volume}{14}
#        \\field{year}{1998}
#        \\field{pages}{17\\bibrangedash 30}
#        \\range{pages}{14}
#        \\keyw{keyw1,keyw2}
#      \\endentry
#  '

#   Failed test 'bbl with > maxcitenames, empty alphaothers'
#   at t/basic-misc.t line 595.
# --- Got
# +++ Expected
# @@ -1,116 +1,116 @@
#  '    \\entry{murray}{article}{}
#        \\name{author}{14}{}{%
#          {{uniquename=0,uniquepart=base,hash=1c180cd8a2042c60a0f1dda22e34794a}{%
#             family={Hostetler},
#             familyi={H\\bibinitperiod},
#             given={Michael\\bibnamedelima J.},
#             giveni={M\\bibinitperiod\\bibinitdelim J\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=2030d395cebb15e0da06bd52f115049e}{%
#             family={Wingate},
#             familyi={W\\bibinitperiod},
#             given={Julia\\bibnamedelima E.},
#             giveni={J\\bibinitperiod\\bibinitdelim E\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=76100791c221471771c6bf1dbbc0975d}{%
#             family={Zhong},
#             familyi={Z\\bibinitperiod},
#             given={Chuan-Jian},
#             giveni={C\\bibinithyphendelim J\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=06d5aa45c5c29069024ba0cdd1d32ead}{%
#             family={Harris},
#             familyi={H\\bibinitperiod},
#             given={Jay\\bibnamedelima E.},
#             giveni={J\\bibinitperiod\\bibinitdelim E\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=e9020055de8cefbc4a22aa3232d3fbab}{%
#             family={Vachet},
#             familyi={V\\bibinitperiod},
#             given={Richard\\bibnamedelima W.},
#             giveni={R\\bibinitperiod\\bibinitdelim W\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=7e4f8edb775a146bcbbeeafed50a0360}{%
#             family={Clark},
#             familyi={C\\bibinitperiod},
#             given={Michael\\bibnamedelima R.},
#             giveni={M\\bibinitperiod\\bibinitdelim R\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=835e54469f856c3fcb684033251ee209}{%
#             family={Londono},
#             familyi={L\\bibinitperiod},
#             given={J.\\bibnamedelimi David},
#             giveni={J\\bibinitperiod\\bibinitdelim D\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=c36de3411f9881a05ab58a3db9a5b945}{%
#             family={Green},
#             familyi={G\\bibinitperiod},
#             given={Stephen\\bibnamedelima J.},
#             giveni={S\\bibinitperiod\\bibinitdelim J\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=aed4e73d98e6c7b39ce8dd8daeec0702}{%
#             family={Stokes},
#             familyi={S\\bibinitperiod},
#             given={Jennifer\\bibnamedelima J.},
#             giveni={J\\bibinitperiod\\bibinitdelim J\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=13e766e053b44242f97acf0b776df72b}{%
#             family={Wignall},
#             familyi={W\\bibinitperiod},
#             given={George\\bibnamedelima D.},
#             giveni={G\\bibinitperiod\\bibinitdelim D\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=9a1aea8c8c5706554440d568ccbc0850}{%
#             family={Glish},
#             familyi={G\\bibinitperiod},
#             given={Gary\\bibnamedelima L.},
#             giveni={G\\bibinitperiod\\bibinitdelim L\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=ab2f6cef185e0b8cc0360f2fd84bcb3f}{%
#             family={Porter},
#             familyi={P\\bibinitperiod},
#             given={Marc\\bibnamedelima D.},
#             giveni={M\\bibinitperiod\\bibinitdelim D\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=84f346653233f1532a42873769dd6553}{%
#             family={Evans},
#             familyi={E\\bibinitperiod},
#             given={Neal\\bibnamedelima D.},
#             giveni={N\\bibinitperiod\\bibinitdelim D\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,hash=ea266d9882f073db41b2567f03c3da5c}{%
#             family={Murray},
#             familyi={M\\bibinitperiod},
#             given={Royce\\bibnamedelima W.},
#             giveni={R\\bibinitperiod\\bibinitdelim W\\bibinitperiod},
#             givenun=0}}%
#        }
#        \\strng{namehash}{0c2086c92b65b24b0fb04b9462cf6c00}
#        \\strng{fullhash}{1572cc3fd324f560e5e71d041a6bd764}
#        \\strng{bibnamehash}{132c55db0f03fae26126bc20d94cd834}
#        \\strng{authorbibnamehash}{132c55db0f03fae26126bc20d94cd834}
#        \\strng{authornamehash}{0c2086c92b65b24b0fb04b9462cf6c00}
#        \\strng{authorfullhash}{1572cc3fd324f560e5e71d041a6bd764}
#        \\field{labelalpha}{Hos98}
#        \\field{sortinit}{H}
# -      \\field{sortinithash}{6db6145dae8dc9e1271a8d556090b50a}
# +      \\field{sortinithash}{5f15a7bc777ad49ff15aa4d2831b1681}
#        \\true{singletitle}
#        \\true{uniquework}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{shorttitle}
#        \\field{annotation}{An \\texttt{article} entry with \\arabic{author} authors. By default, long author and editor lists are automatically truncated. This is configurable}
#        \\field{indextitle}{Alkanethiolate gold cluster molecules}
#        \\field{journaltitle}{Langmuir}
#        \\field{langid}{english}
#        \\field{langidopts}{variant=american}
#        \\field{number}{1}
#        \\field{shorttitle}{Alkanethiolate gold cluster molecules}
#        \\field{subtitle}{Core and monolayer properties as a function of core size}
#        \\field{title}{Alkanethiolate gold cluster molecules with core diameters from 1.5 to 5.2~nm}
#        \\field{volume}{14}
#        \\field{year}{1998}
#        \\field{pages}{17\\bibrangedash 30}
#        \\range{pages}{14}
#        \\keyw{keyw1,keyw2}
#      \\endentry
#  '

#   Failed test 'namehash/fullhash 1'
#   at t/basic-misc.t line 598.
# --- Got
# +++ Expected
# @@ -1,38 +1,38 @@
#  '    \\entry{anon1}{unpublished}{}
#        \\name{author}{1}{}{%
#          {{hash=a66f357fe2fd356fe49959173522a651}{%
#             family={AnonymousX},
#             familyi={A\\bibinitperiod}}}%
#        }
#        \\name{shortauthor}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=9873a6cc65c553faa2b21aaad626fe4b}{%
#             family={XAnony},
#             familyi={X\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{9873a6cc65c553faa2b21aaad626fe4b}
#        \\strng{fullhash}{a66f357fe2fd356fe49959173522a651}
#        \\strng{bibnamehash}{9873a6cc65c553faa2b21aaad626fe4b}
#        \\strng{authorbibnamehash}{a66f357fe2fd356fe49959173522a651}
#        \\strng{authornamehash}{a66f357fe2fd356fe49959173522a651}
#        \\strng{authorfullhash}{a66f357fe2fd356fe49959173522a651}
#        \\strng{shortauthorbibnamehash}{9873a6cc65c553faa2b21aaad626fe4b}
#        \\strng{shortauthornamehash}{9873a6cc65c553faa2b21aaad626fe4b}
#        \\strng{shortauthorfullhash}{9873a6cc65c553faa2b21aaad626fe4b}
#        \\field{labelalpha}{XAn35}
#        \\field{sortinit}{A}
# -      \\field{sortinithash}{a3dcedd53b04d1adfd5ac303ecd5e6fa}
# +      \\field{sortinithash}{d77c7cdd82ff690d4c3ef13216f92f0b}
#        \\true{singletitle}
#        \\true{uniquework}
#        \\field{labelnamesource}{shortauthor}
#        \\field{labeltitlesource}{shorttitle}
#        \\field{langid}{english}
#        \\field{langidopts}{variant=american}
#        \\field{note}{anon1}
#        \\field{shorttitle}{Shorttitle}
#        \\field{title}{Title1}
#        \\field{year}{1835}
#        \\field{pages}{111\\bibrangedash 118}
#        \\range{pages}{8}
#        \\keyw{arc}
#      \\endentry
#  '

#   Failed test 'namehash/fullhash 2'
#   at t/basic-misc.t line 599.
# --- Got
# +++ Expected
# @@ -1,38 +1,38 @@
#  '    \\entry{anon2}{unpublished}{}
#        \\name{author}{1}{}{%
#          {{hash=a0bccee4041bc840e14c06e5ba7f083c}{%
#             family={AnonymousY},
#             familyi={A\\bibinitperiod}}}%
#        }
#        \\name{shortauthor}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=f64c29e89ea49402b997956610b58ef6}{%
#             family={YAnony},
#             familyi={Y\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{f64c29e89ea49402b997956610b58ef6}
#        \\strng{fullhash}{a0bccee4041bc840e14c06e5ba7f083c}
#        \\strng{bibnamehash}{f64c29e89ea49402b997956610b58ef6}
#        \\strng{authorbibnamehash}{a0bccee4041bc840e14c06e5ba7f083c}
#        \\strng{authornamehash}{a0bccee4041bc840e14c06e5ba7f083c}
#        \\strng{authorfullhash}{a0bccee4041bc840e14c06e5ba7f083c}
#        \\strng{shortauthorbibnamehash}{f64c29e89ea49402b997956610b58ef6}
#        \\strng{shortauthornamehash}{f64c29e89ea49402b997956610b58ef6}
#        \\strng{shortauthorfullhash}{f64c29e89ea49402b997956610b58ef6}
#        \\field{labelalpha}{YAn39}
#        \\field{sortinit}{A}
# -      \\field{sortinithash}{a3dcedd53b04d1adfd5ac303ecd5e6fa}
# +      \\field{sortinithash}{d77c7cdd82ff690d4c3ef13216f92f0b}
#        \\true{singletitle}
#        \\true{uniquework}
#        \\field{labelnamesource}{shortauthor}
#        \\field{labeltitlesource}{shorttitle}
#        \\field{langid}{english}
#        \\field{langidopts}{variant=american}
#        \\field{note}{anon2}
#        \\field{shorttitle}{Shorttitle}
#        \\field{title}{Title2}
#        \\field{year}{1839}
#        \\field{pages}{1176\\bibrangedash 1276}
#        \\range{pages}{101}
#        \\keyw{arc}
#      \\endentry
#  '

#   Failed test 'URL encoding - 2'
#   at t/basic-misc.t line 669.
# --- Got
# +++ Expected
# @@ -1 +1 @@
# -"    \\entry{url1}{misc}{}\n      \\name{author}{1}{}{%\n        {{uniquename=0,uniquepart=base,hash=b2106a3dda6c5a4879a0cab37e9cca55}{%\n           family={Alias},\n           familyi={A\\bibinitperiod},\n           given={Alan},\n           giveni={A\\bibinitperiod},\n           givenun=0}}%\n      }\n      \\strng{namehash}{b2106a3dda6c5a4879a0cab37e9cca55}\n      \\strng{fullhash}{b2106a3dda6c5a4879a0cab37e9cca55}\n      \\strng{bibnamehash}{b2106a3dda6c5a4879a0cab37e9cca55}\n      \\strng{authorbibnamehash}{b2106a3dda6c5a4879a0cab37e9cca55}\n      \\strng{authornamehash}{b2106a3dda6c5a4879a0cab37e9cca55}\n      \\strng{authorfullhash}{b2106a3dda6c5a4879a0cab37e9cca55}\n      \\field{extraname}{4}\n      \\field{labelalpha}{Ali05}\n      \\field{sortinit}{A}\n      \\field{sortinithash}{a3dcedd53b04d1adfd5ac303ecd5e6fa}\n      \\field{extraalpha}{4}\n      \\field{labelnamesource}{author}\n      \\field{year}{2005}\n      \\field{dateera}{ce}\n      \\verb{urlraw}\n      \\verb http://www.something.com/q=\x{e1}\x{160}\n      \\endverb\n      \\verb{url}\n      \\verb http://www.something.com/q=%C3%A1%C5%A0\n      \\endverb\n      \\lverb{urls}{2}\n      \\lverb http://www.something.com/q=%C3%A1%C5%A0\n      \\lverb http://www.sun.com\n      \\endlverb\n    \\endentry\n"
# +"    \\entry{url1}{misc}{}\n      \\name{author}{1}{}{%\n        {{uniquename=0,uniquepart=base,hash=b2106a3dda6c5a4879a0cab37e9cca55}{%\n           family={Alias},\n           familyi={A\\bibinitperiod},\n           given={Alan},\n           giveni={A\\bibinitperiod},\n           givenun=0}}%\n      }\n      \\strng{namehash}{b2106a3dda6c5a4879a0cab37e9cca55}\n      \\strng{fullhash}{b2106a3dda6c5a4879a0cab37e9cca55}\n      \\strng{bibnamehash}{b2106a3dda6c5a4879a0cab37e9cca55}\n      \\strng{authorbibnamehash}{b2106a3dda6c5a4879a0cab37e9cca55}\n      \\strng{authornamehash}{b2106a3dda6c5a4879a0cab37e9cca55}\n      \\strng{authorfullhash}{b2106a3dda6c5a4879a0cab37e9cca55}\n      \\field{extraname}{4}\n      \\field{labelalpha}{Ali05}\n      \\field{sortinit}{A}\n      \\field{sortinithash}{d77c7cdd82ff690d4c3ef13216f92f0b}\n      \\field{extraalpha}{4}\n      \\field{labelnamesource}{author}\n      \\field{year}{2005}\n      \\field{dateera}{ce}\n      \\verb{urlraw}\n      \\verb http://www.something.com/q=\x{e1}\x{160}\n      \\endverb\n      \\verb{url}\n      \\verb http://www.something.com/q=%C3%A1%C5%A0\n      \\endverb\n      \\lverb{urls}{2}\n      \\lverb http://www.something.com/q=%C3%A1%C5%A0\n      \\lverb http://www.sun.com\n      \\endlverb\n    \\endentry\n"

#   Failed test 'ISBN options - 1'
#   at t/basic-misc.t line 746.
# --- Got
# +++ Expected
# @@ -1,24 +1,24 @@
#  '    \\entry{isbn1}{misc}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=f6595ccb9db5f634e7bb242a3f78e5f9}{%
#             family={Flummox},
#             familyi={F\\bibinitperiod},
#             given={Fred},
#             giveni={F\\bibinitperiod},
#             givenun=0}}%
#        }
#        \\strng{namehash}{f6595ccb9db5f634e7bb242a3f78e5f9}
#        \\strng{fullhash}{f6595ccb9db5f634e7bb242a3f78e5f9}
#        \\strng{bibnamehash}{f6595ccb9db5f634e7bb242a3f78e5f9}
#        \\strng{authorbibnamehash}{f6595ccb9db5f634e7bb242a3f78e5f9}
#        \\strng{authornamehash}{f6595ccb9db5f634e7bb242a3f78e5f9}
#        \\strng{authorfullhash}{f6595ccb9db5f634e7bb242a3f78e5f9}
#        \\field{extraname}{1}
#        \\field{labelalpha}{Flu}
#        \\field{sortinit}{F}
# -      \\field{sortinithash}{fb0c0faa89eb6abae8213bf60e6799ea}
# +      \\field{sortinithash}{669c706c6f1fbf3b5a83d26f1d9e9e72}
#        \\field{extraalpha}{1}
#        \\field{labelnamesource}{author}
#        \\field{isbn}{978-0-8165-2066-4}
#      \\endentry
#  '

#   Failed test 'ISBN options - 2'
#   at t/basic-misc.t line 747.
# --- Got
# +++ Expected
# @@ -1,24 +1,24 @@
#  '    \\entry{isbn2}{misc}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=f6595ccb9db5f634e7bb242a3f78e5f9}{%
#             family={Flummox},
#             familyi={F\\bibinitperiod},
#             given={Fred},
#             giveni={F\\bibinitperiod},
#             givenun=0}}%
#        }
#        \\strng{namehash}{f6595ccb9db5f634e7bb242a3f78e5f9}
#        \\strng{fullhash}{f6595ccb9db5f634e7bb242a3f78e5f9}
#        \\strng{bibnamehash}{f6595ccb9db5f634e7bb242a3f78e5f9}
#        \\strng{authorbibnamehash}{f6595ccb9db5f634e7bb242a3f78e5f9}
#        \\strng{authornamehash}{f6595ccb9db5f634e7bb242a3f78e5f9}
#        \\strng{authorfullhash}{f6595ccb9db5f634e7bb242a3f78e5f9}
#        \\field{extraname}{2}
#        \\field{labelalpha}{Flu}
#        \\field{sortinit}{F}
# -      \\field{sortinithash}{fb0c0faa89eb6abae8213bf60e6799ea}
# +      \\field{sortinithash}{669c706c6f1fbf3b5a83d26f1d9e9e72}
#        \\field{extraalpha}{2}
#        \\field{labelnamesource}{author}
#        \\field{isbn}{978-0-8165-2066-4}
#      \\endentry
#  '

#   Failed test 'Clone - 1'
#   at t/basic-misc.t line 875.
# --- Got
# +++ Expected
# @@ -1,28 +1,28 @@
#  '    \\entry{snk1}{book}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=83330b0520b5d4ea57529a23b404d43d}{%
#             family={Doe},
#             familyi={D\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod},
#             givenun=0,
#             prefix={von},
#             prefixi={v\\bibinitperiod},
#             suffix={Jr},
#             suffixi={J\\bibinitperiod},
#             suffixun=0}}%
#        }
#        \\strng{namehash}{83330b0520b5d4ea57529a23b404d43d}
#        \\strng{fullhash}{83330b0520b5d4ea57529a23b404d43d}
#        \\strng{bibnamehash}{83330b0520b5d4ea57529a23b404d43d}
#        \\strng{authorbibnamehash}{83330b0520b5d4ea57529a23b404d43d}
#        \\strng{authornamehash}{83330b0520b5d4ea57529a23b404d43d}
#        \\strng{authorfullhash}{83330b0520b5d4ea57529a23b404d43d}
#        \\field{extraname}{2}
#        \\field{labelalpha}{vDoe}
#        \\field{sortinit}{v}
# -      \\field{sortinithash}{02432525618c08e2b03cac47c19764af}
# +      \\field{sortinithash}{75dd7385c90b2252c3ae853a80ca853b}
#        \\field{extraalpha}{2}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Clone - 2'
#   at t/basic-misc.t line 876.
# --- Got
# +++ Expected
# @@ -1,29 +1,29 @@
#  '    \\entry{clone-snk1}{book}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=83330b0520b5d4ea57529a23b404d43d}{%
#             family={Doe},
#             familyi={D\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod},
#             givenun=0,
#             prefix={von},
#             prefixi={v\\bibinitperiod},
#             suffix={Jr},
#             suffixi={J\\bibinitperiod},
#             suffixun=0}}%
#        }
#        \\strng{namehash}{83330b0520b5d4ea57529a23b404d43d}
#        \\strng{fullhash}{83330b0520b5d4ea57529a23b404d43d}
#        \\strng{bibnamehash}{83330b0520b5d4ea57529a23b404d43d}
#        \\strng{authorbibnamehash}{83330b0520b5d4ea57529a23b404d43d}
#        \\strng{authornamehash}{83330b0520b5d4ea57529a23b404d43d}
#        \\strng{authorfullhash}{83330b0520b5d4ea57529a23b404d43d}
#        \\field{extraname}{1}
#        \\field{labelalpha}{vDoe}
#        \\field{sortinit}{v}
# -      \\field{sortinithash}{02432525618c08e2b03cac47c19764af}
# +      \\field{sortinithash}{75dd7385c90b2252c3ae853a80ca853b}
#        \\field{extraalpha}{1}
#        \\field{labelnamesource}{author}
#        \\field{addendum}{add}
#      \\endentry
#  '

#   Failed test 'Extended name test - 1'
#   at t/basic-misc.t line 890.
# --- Got
# +++ Expected
# @@ -1,30 +1,30 @@
#  '    \\entry{ent1}{book}{}
#        \\name{author}{2}{sortingnamekeytemplatename=snks1}{%
#          {{uniquename=0,uniquepart=base,hash=6b3653417f9aa97391c37cff5dfda7fa}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={Simon},
#             giveni={S\\bibinitperiod},
#             givenun=0}}%
#          {{uniquename=0,uniquepart=base,sortingnamekeytemplatename=snks2,hash=878a51e6f69e95562d15cb8a3ead5c95}{%
#             family={Brown},
#             familyi={B\\bibinitperiod},
#             given={Brian},
#             giveni={B\\bibinitperiod},
#             givenun=0,
#             prefix={de},
#             prefixi={d\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{b2536a425d549b46de5f21c4d468050a}
#        \\strng{fullhash}{b2536a425d549b46de5f21c4d468050a}
#        \\strng{bibnamehash}{b2536a425d549b46de5f21c4d468050a}
#        \\strng{authorbibnamehash}{b2536a425d549b46de5f21c4d468050a}
#        \\strng{authornamehash}{b2536a425d549b46de5f21c4d468050a}
#        \\strng{authorfullhash}{b2536a425d549b46de5f21c4d468050a}
#        \\field{labelalpha}{SdB}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\true{singletitle}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Decoding verbatim fields - 1'
#   at t/basic-misc.t line 893.
# --- Got
# +++ Expected
# @@ -1,25 +1,25 @@
#  '    \\entry{verb1}{book}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=cac5a25f503e71f5ef28f474e14007b6}{%
#             family={Allright},
#             familyi={A\\bibinitperiod},
#             given={Arthur},
#             giveni={A\\bibinitperiod},
#             givenun=0}}%
#        }
#        \\strng{namehash}{cac5a25f503e71f5ef28f474e14007b6}
#        \\strng{fullhash}{cac5a25f503e71f5ef28f474e14007b6}
#        \\strng{bibnamehash}{cac5a25f503e71f5ef28f474e14007b6}
#        \\strng{authorbibnamehash}{cac5a25f503e71f5ef28f474e14007b6}
#        \\strng{authornamehash}{cac5a25f503e71f5ef28f474e14007b6}
#        \\strng{authorfullhash}{cac5a25f503e71f5ef28f474e14007b6}
#        \\field{labelalpha}{All}
#        \\field{sortinit}{A}
# -      \\field{sortinithash}{a3dcedd53b04d1adfd5ac303ecd5e6fa}
# +      \\field{sortinithash}{d77c7cdd82ff690d4c3ef13216f92f0b}
#        \\true{singletitle}
#        \\field{labelnamesource}{author}
#        \\verb{verba}
#        \\verb \\=y.\\"a
#        \\endverb
#      \\endentry
#  '
# Looks like you failed 14 tests of 69.
t/basic-misc.t ............
Dubious, test returned 14 (wstat 3584, 0xe00)
Failed 14/69 subtests
t/bcfvalidation.t ......... ok

#   Failed test 'BibLaTeXML - 1'
#   at t/biblatexml.t line 169.
# --- Got
# +++ Expected
# @@ -1,104 +1,104 @@
#  '    \\entry{bltx1}{misc}{useprefix=false}
#        \\true{moreauthor}
#        \\true{morelabelname}
#        \\name{author}{3}{useprefix=true}{%
#          {{hash=bdef740dab20c2b52a3b6e0563c42bdb}{%
#             family={Булгаков},
#             familyi={Б\\bibinitperiod},
#             given={Павел\\bibnamedelima Георгиевич},
#             giveni={П\\bibinitperiod\\bibinitdelim Г\\bibinitperiod},
#             prefix={von},
#             prefixi={v\\bibinitperiod}}}%
#          {{useprefix=false,hash=485f1e5d5e81a43fe067b440706c4979}{%
#             family={РРозенфельд},
#             familyi={Р\\bibinitperiod},
#             given={Борис-ZZ\\bibnamedelima Aбрамович},
#             giveni={Б\\bibinithyphendelim Z\\bibinitperiod\\bibinitdelim A\\bibinitperiod},
#             prefix={von},
#             prefixi={v\\bibinitperiod}}}%
#          {{hash=39dcc744aabf73006cb446d70a1beea2}{%
#             family={Aхмедов},
#             familyi={A\\bibinitperiod},
#             given={Ашраф\\bibnamedelima Ахмедович},
#             giveni={A\\bibinitperiod\\bibinitdelim А\\bibinitperiod}}}%
#        }
#        \\name{foreword}{1}{}{%
#          {{hash=a7a73749ea467229221b7e9cbf870988}{%
#             family={Brown},
#             familyi={B\\bibinitperiod},
#             given={John\\bibnamedelimb },
#             giveni={J\\bibinitperiod}}}%
#        }
#        \\name{translator}{1}{}{%
#          {{hash=b44eba830fe9817fbe8e53c82f1cbe04}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={Paul},
#             giveni={P\\bibinitperiod}}}%
#        }
#        \\list{language}{1}{%
#          {russian}%
#        }
#        \\list{location}{1}{%
#          {Москва}%
#        }
#        \\list{publisher}{1}{%
#          {Наука}%
#        }
#        \\strng{namehash}{3400c73d7bf3e361d36350deb4832ad7}
#        \\strng{fullhash}{3400c73d7bf3e361d36350deb4832ad7}
#        \\strng{bibnamehash}{3400c73d7bf3e361d36350deb4832ad7}
#        \\strng{authorbibnamehash}{3400c73d7bf3e361d36350deb4832ad7}
#        \\strng{authornamehash}{3400c73d7bf3e361d36350deb4832ad7}
#        \\strng{authorfullhash}{3400c73d7bf3e361d36350deb4832ad7}
#        \\strng{forewordbibnamehash}{a7a73749ea467229221b7e9cbf870988}
#        \\strng{forewordnamehash}{a7a73749ea467229221b7e9cbf870988}
#        \\strng{forewordfullhash}{a7a73749ea467229221b7e9cbf870988}
#        \\strng{translatorbibnamehash}{b44eba830fe9817fbe8e53c82f1cbe04}
#        \\strng{translatornamehash}{b44eba830fe9817fbe8e53c82f1cbe04}
#        \\strng{translatorfullhash}{b44eba830fe9817fbe8e53c82f1cbe04}
#        \\field{sortinit}{v}
# -      \\field{sortinithash}{02432525618c08e2b03cac47c19764af}
# +      \\field{sortinithash}{75dd7385c90b2252c3ae853a80ca853b}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{addendum}{userc}
#        \\field{eventday}{16}
#        \\field{eventendday}{17}
#        \\field{eventendmonth}{5}
#        \\field{eventendyear}{1990}
#        \\field{eventmonth}{5}
#        \\field{eventyear}{1990}
#        \\field{origyear}{356}
#        \\field{pagetotal}{240}
#        \\field{relatedstring}{Somestring}
#        \\field{relatedtype}{reprint}
#        \\field{series}{Научно-биографическая литература}
#        \\field{title}{Мухаммад ибн муса ал-Хорезми. Около 783 – около 850}
#        \\field{urlendyear}{}
#        \\field{urlyear}{1991}
#        \\field{userb}{usera}
#        \\field{userd}{userc}
#        \\field{usere}{a}
#        \\field{year}{1980}
#        \\field{dateunspecified}{yearindecade}
#        \\field{dateera}{ce}
#        \\field{eventenddateera}{ce}
#        \\field{eventdateera}{ce}
#        \\field{origdateera}{bce}
#        \\true{urldatecirca}
#        \\field{urldateera}{ce}
#        \\field{pages}{1\\bibrangedash 10\\bibrangessep 30\\bibrangedash 34}
#        \\range{pages}{15}
#        \\annotation{field}{author}{alt}{}{}{0}{names-ann3}
#        \\annotation{field}{author}{default}{}{}{0}{names-ann}
#        \\annotation{field}{language}{default}{}{}{0}{list-ann1}
#        \\annotation{field}{title}{default}{}{}{0}{field-ann1}
#        \\annotation{item}{author}{default}{1}{}{0}{name-ann1}
#        \\annotation{item}{author}{default}{3}{}{0}{name-ann2}
#        \\annotation{item}{language}{default}{1}{}{0}{item-ann1}
#        \\annotation{part}{author}{default}{1}{given}{1}{namepart-ann1}
#        \\annotation{part}{author}{default}{2}{family}{0}{namepart-ann2}
#      \\endentry
#  '

#   Failed test 'BibLaTeXML automapcreate - 1'
#   at t/biblatexml.t line 173.
# --- Got
# +++ Expected
# @@ -1,5 +1,5 @@
#  '    \\entry{loopkey:a}{book}{}
#        \\field{sortinit}{0}
# -      \\field{sortinithash}{bcf7a1f4afb88b7299f988caccb80d1c}
# +      \\field{sortinithash}{168ad0c7c5ed09f1d28c6675717b5b03}
#      \\endentry
#  '
# Looks like you failed 2 tests of 5.
t/biblatexml.t ............
Dubious, test returned 2 (wstat 512, 0x200)
Failed 2/5 subtests
 t/bibtex-aliases.t ........ ok
t/bibtex-output.t ......... ok
t/configfile.t ............ ok

#   Failed test 'crossref test 1'
#   at t/crossrefs.t line 841.
# --- Got
# +++ Expected
# @@ -1,44 +1,44 @@
#  '    \\entry{cr1}{inbook}{}
#        \\name{author}{1}{}{%
#          {{hash=121b6dc164b5b619c81c670fbd823f12}{%
#             family={Gullam},
#             familyi={G\\bibinitperiod},
#             given={Graham},
#             giveni={G\\bibinitperiod}}}%
#        }
#        \\name{editor}{1}{}{%
#          {{hash=c129df5593fdaa7475548811bfbb227d}{%
#             family={Erbriss},
#             familyi={E\\bibinitperiod},
#             given={Edgar},
#             giveni={E\\bibinitperiod}}}%
#        }
#        \\list{publisher}{1}{%
#          {Grimble}%
#        }
#        \\strng{namehash}{121b6dc164b5b619c81c670fbd823f12}
#        \\strng{fullhash}{121b6dc164b5b619c81c670fbd823f12}
#        \\strng{bibnamehash}{121b6dc164b5b619c81c670fbd823f12}
#        \\strng{authorbibnamehash}{121b6dc164b5b619c81c670fbd823f12}
#        \\strng{authornamehash}{121b6dc164b5b619c81c670fbd823f12}
#        \\strng{authorfullhash}{121b6dc164b5b619c81c670fbd823f12}
#        \\strng{editorbibnamehash}{c129df5593fdaa7475548811bfbb227d}
#        \\strng{editornamehash}{c129df5593fdaa7475548811bfbb227d}
#        \\strng{editorfullhash}{c129df5593fdaa7475548811bfbb227d}
#        \\field{sortinit}{G}
# -      \\field{sortinithash}{62eb2aa29549e4fdbd3cb154ec5711cb}
# +      \\field{sortinithash}{5e8d2bf9d38de41b1528bd307546008f}
#        \\true{singletitle}
#        \\true{uniquetitle}
#        \\true{uniquework}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{booktitle}{Graphs of the Continent}
#        \\strng{crossref}{cr_m}
#        \\field{eprintclass}{SOMECLASS}
#        \\field{eprinttype}{SomEPrFiX}
#        \\field{origyear}{1955}
#        \\field{title}{Great and Good Graphs}
#        \\field{year}{1974}
#        \\field{origdateera}{ce}
#      \\endentry
#  '

#   Failed test 'crossref test 2'
#   at t/crossrefs.t line 842.
# --- Got
# +++ Expected
# @@ -1,45 +1,45 @@
#  '    \\entry{cr2}{inbook}{}
#        \\name{author}{1}{}{%
#          {{hash=2d51a96bc0a6804995b3a9ff350c3384}{%
#             family={Fumble},
#             familyi={F\\bibinitperiod},
#             given={Frederick},
#             giveni={F\\bibinitperiod}}}%
#        }
#        \\name{editor}{1}{}{%
#          {{hash=c129df5593fdaa7475548811bfbb227d}{%
#             family={Erbriss},
#             familyi={E\\bibinitperiod},
#             given={Edgar},
#             giveni={E\\bibinitperiod}}}%
#        }
#        \\list{institution}{1}{%
#          {Institution}%
#        }
#        \\list{publisher}{1}{%
#          {Grimble}%
#        }
#        \\strng{namehash}{2d51a96bc0a6804995b3a9ff350c3384}
#        \\strng{fullhash}{2d51a96bc0a6804995b3a9ff350c3384}
#        \\strng{bibnamehash}{2d51a96bc0a6804995b3a9ff350c3384}
#        \\strng{authorbibnamehash}{2d51a96bc0a6804995b3a9ff350c3384}
#        \\strng{authornamehash}{2d51a96bc0a6804995b3a9ff350c3384}
#        \\strng{authorfullhash}{2d51a96bc0a6804995b3a9ff350c3384}
#        \\strng{editorbibnamehash}{c129df5593fdaa7475548811bfbb227d}
#        \\strng{editornamehash}{c129df5593fdaa7475548811bfbb227d}
#        \\strng{editorfullhash}{c129df5593fdaa7475548811bfbb227d}
#        \\field{sortinit}{F}
# -      \\field{sortinithash}{fb0c0faa89eb6abae8213bf60e6799ea}
# +      \\field{sortinithash}{669c706c6f1fbf3b5a83d26f1d9e9e72}
#        \\true{singletitle}
#        \\true{uniquetitle}
#        \\true{uniquework}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{booktitle}{Graphs of the Continent}
#        \\strng{crossref}{cr_m}
#        \\field{origyear}{1943}
#        \\field{title}{Fabulous Fourier Forms}
#        \\field{year}{1974}
#        \\field{origdateera}{ce}
#      \\endentry
#  '

#   Failed test 'crossref test 3'
#   at t/crossrefs.t line 843.
# --- Got
# +++ Expected
# @@ -1,23 +1,23 @@
#  '    \\entry{cr_m}{book}{}
#        \\name{editor}{1}{}{%
#          {{hash=c129df5593fdaa7475548811bfbb227d}{%
#             family={Erbriss},
#             familyi={E\\bibinitperiod},
#             given={Edgar},
#             giveni={E\\bibinitperiod}}}%
#        }
#        \\list{publisher}{1}{%
#          {Grimble}%
#        }
#        \\strng{editorbibnamehash}{c129df5593fdaa7475548811bfbb227d}
#        \\strng{editornamehash}{c129df5593fdaa7475548811bfbb227d}
#        \\strng{editorfullhash}{c129df5593fdaa7475548811bfbb227d}
#        \\field{sortinit}{G}
# -      \\field{sortinithash}{62eb2aa29549e4fdbd3cb154ec5711cb}
# +      \\field{sortinithash}{5e8d2bf9d38de41b1528bd307546008f}
#        \\true{crossrefsource}
#        \\true{uniquetitle}
#        \\field{labeltitlesource}{title}
#        \\field{title}{Graphs of the Continent}
#        \\field{year}{1974}
#      \\endentry
#  '

#   Failed test 'crossref test 4'
#   at t/crossrefs.t line 844.
# --- Got
# +++ Expected
# @@ -1,43 +1,43 @@
#  '    \\entry{cr3}{inbook}{}
#        \\name{author}{1}{}{%
#          {{hash=2baf676a220704f6914223aefccaaa88}{%
#             family={Aptitude},
#             familyi={A\\bibinitperiod},
#             given={Arthur},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\name{editor}{1}{}{%
#          {{hash=a1f5c22413396d599ec766725b226735}{%
#             family={Monkley},
#             familyi={M\\bibinitperiod},
#             given={Mark},
#             giveni={M\\bibinitperiod}}}%
#        }
#        \\list{publisher}{1}{%
#          {Rancour}%
#        }
#        \\strng{namehash}{2baf676a220704f6914223aefccaaa88}
#        \\strng{fullhash}{2baf676a220704f6914223aefccaaa88}
#        \\strng{bibnamehash}{2baf676a220704f6914223aefccaaa88}
#        \\strng{authorbibnamehash}{2baf676a220704f6914223aefccaaa88}
#        \\strng{authornamehash}{2baf676a220704f6914223aefccaaa88}
#        \\strng{authorfullhash}{2baf676a220704f6914223aefccaaa88}
#        \\strng{editorbibnamehash}{a1f5c22413396d599ec766725b226735}
#        \\strng{editornamehash}{a1f5c22413396d599ec766725b226735}
#        \\strng{editorfullhash}{a1f5c22413396d599ec766725b226735}
#        \\field{sortinit}{A}
# -      \\field{sortinithash}{a3dcedd53b04d1adfd5ac303ecd5e6fa}
# +      \\field{sortinithash}{d77c7cdd82ff690d4c3ef13216f92f0b}
#        \\true{singletitle}
#        \\true{uniquetitle}
#        \\true{uniquework}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{booktitle}{Beasts of the Burbling Burns}
#        \\strng{crossref}{crt}
#        \\field{eprinttype}{sometype}
#        \\field{origyear}{1934}
#        \\field{title}{Arrangements of All Articles}
#        \\field{year}{1996}
#        \\field{origdateera}{ce}
#      \\endentry
#  '

#   Failed test 'crossref test 5'
#   at t/crossrefs.t line 845.
# --- Got
# +++ Expected
# @@ -1,22 +1,22 @@
#  '    \\entry{crt}{book}{}
#        \\name{editor}{1}{}{%
#          {{hash=a1f5c22413396d599ec766725b226735}{%
#             family={Monkley},
#             familyi={M\\bibinitperiod},
#             given={Mark},
#             giveni={M\\bibinitperiod}}}%
#        }
#        \\list{publisher}{1}{%
#          {Rancour}%
#        }
#        \\strng{editorbibnamehash}{a1f5c22413396d599ec766725b226735}
#        \\strng{editornamehash}{a1f5c22413396d599ec766725b226735}
#        \\strng{editorfullhash}{a1f5c22413396d599ec766725b226735}
#        \\field{sortinit}{B}
# -      \\field{sortinithash}{8de16967003c7207dae369d874f1456e}
# +      \\field{sortinithash}{276475738cc058478c1677046f857703}
#        \\true{uniquetitle}
#        \\field{labeltitlesource}{title}
#        \\field{title}{Beasts of the Burbling Burns}
#        \\field{year}{1996}
#      \\endentry
#  '

#   Failed test 'crossref test 6'
#   at t/crossrefs.t line 846.
# --- Got
# +++ Expected
# @@ -1,41 +1,41 @@
#  '    \\entry{cr4}{inbook}{}
#        \\name{author}{1}{}{%
#          {{hash=50ef7fd3a1be33bccc5de2768b013836}{%
#             family={Mumble},
#             familyi={M\\bibinitperiod},
#             given={Morris},
#             giveni={M\\bibinitperiod}}}%
#        }
#        \\name{editor}{1}{}{%
#          {{hash=6ea89bd4958743a20b70fe17647d6af5}{%
#             family={Jermain},
#             familyi={J\\bibinitperiod},
#             given={Jeremy},
#             giveni={J\\bibinitperiod}}}%
#        }
#        \\list{publisher}{1}{%
#          {Pillsbury}%
#        }
#        \\strng{namehash}{50ef7fd3a1be33bccc5de2768b013836}
#        \\strng{fullhash}{50ef7fd3a1be33bccc5de2768b013836}
#        \\strng{bibnamehash}{50ef7fd3a1be33bccc5de2768b013836}
#        \\strng{authorbibnamehash}{50ef7fd3a1be33bccc5de2768b013836}
#        \\strng{authornamehash}{50ef7fd3a1be33bccc5de2768b013836}
#        \\strng{authorfullhash}{50ef7fd3a1be33bccc5de2768b013836}
#        \\strng{editorbibnamehash}{6ea89bd4958743a20b70fe17647d6af5}
#        \\strng{editornamehash}{6ea89bd4958743a20b70fe17647d6af5}
#        \\strng{editorfullhash}{6ea89bd4958743a20b70fe17647d6af5}
#        \\field{sortinit}{M}
# -      \\field{sortinithash}{2e5c2f51f7fa2d957f3206819bf86dc3}
# +      \\field{sortinithash}{cfd219b90152c06204fab207bc6c7cab}
#        \\true{singletitle}
#        \\true{uniquetitle}
#        \\true{uniquework}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{booktitle}{Vanquished, Victor, Vandal}
#        \\field{origyear}{1911}
#        \\field{title}{Enterprising Entities}
#        \\field{year}{1945}
#        \\field{origdateera}{ce}
#      \\endentry
#  '

#   Failed test 'crossref test (inheritance) 8'
#   at t/crossrefs.t line 848.
# --- Got
# +++ Expected
# @@ -1,47 +1,47 @@
#  '    \\entry{cr6}{inproceedings}{}
#        \\name{author}{1}{}{%
#          {{hash=8ab39ee68c55046dc1f05d657fcefed9}{%
#             family={Author},
#             familyi={A\\bibinitperiod},
#             given={Firstname},
#             giveni={F\\bibinitperiod}}}%
#        }
#        \\name{editor}{1}{}{%
#          {{hash=344a7f427fb765610ef96eb7bce95257}{%
#             family={Editor},
#             familyi={E\\bibinitperiod}}}%
#        }
#        \\list{location}{1}{%
#          {Address}%
#        }
#        \\strng{namehash}{8ab39ee68c55046dc1f05d657fcefed9}
#        \\strng{fullhash}{8ab39ee68c55046dc1f05d657fcefed9}
#        \\strng{bibnamehash}{8ab39ee68c55046dc1f05d657fcefed9}
#        \\strng{authorbibnamehash}{8ab39ee68c55046dc1f05d657fcefed9}
#        \\strng{authornamehash}{8ab39ee68c55046dc1f05d657fcefed9}
#        \\strng{authorfullhash}{8ab39ee68c55046dc1f05d657fcefed9}
#        \\strng{editorbibnamehash}{344a7f427fb765610ef96eb7bce95257}
#        \\strng{editornamehash}{344a7f427fb765610ef96eb7bce95257}
#        \\strng{editorfullhash}{344a7f427fb765610ef96eb7bce95257}
#        \\field{extraname}{2}
#        \\field{sortinit}{A}
# -      \\field{sortinithash}{a3dcedd53b04d1adfd5ac303ecd5e6fa}
# +      \\field{sortinithash}{d77c7cdd82ff690d4c3ef13216f92f0b}
#        \\true{uniquetitle}
#        \\true{uniquework}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{booktitle}{Manual booktitle}
#        \\field{eventday}{21}
#        \\field{eventendday}{24}
#        \\field{eventendmonth}{8}
#        \\field{eventendyear}{2009}
#        \\field{eventmonth}{8}
#        \\field{eventtitle}{Title of the event}
#        \\field{eventyear}{2009}
#        \\field{title}{Title of inproceeding}
#        \\field{venue}{Location of event}
#        \\field{year}{2009}
#        \\field{pages}{123\\bibrangedash}
#        \\range{pages}{-1}
#      \\endentry
#  '

#   Failed test 'crossref test (inheritance) 9'
#   at t/crossrefs.t line 849.
# --- Got
# +++ Expected
# @@ -1,46 +1,46 @@
#  '    \\entry{cr7}{inbook}{}
#        \\name{author}{1}{}{%
#          {{hash=8ab39ee68c55046dc1f05d657fcefed9}{%
#             family={Author},
#             familyi={A\\bibinitperiod},
#             given={Firstname},
#             giveni={F\\bibinitperiod}}}%
#        }
#        \\name{bookauthor}{1}{}{%
#          {{hash=91a1dd4aeed3c4ec29ca74c4e778be5f}{%
#             family={Bookauthor},
#             familyi={B\\bibinitperiod},
#             given={Brian},
#             giveni={B\\bibinitperiod}}}%
#        }
#        \\list{publisher}{1}{%
#          {Publisher of proceeding}%
#        }
#        \\strng{namehash}{8ab39ee68c55046dc1f05d657fcefed9}
#        \\strng{fullhash}{8ab39ee68c55046dc1f05d657fcefed9}
#        \\strng{bibnamehash}{8ab39ee68c55046dc1f05d657fcefed9}
#        \\strng{authorbibnamehash}{8ab39ee68c55046dc1f05d657fcefed9}
#        \\strng{authornamehash}{8ab39ee68c55046dc1f05d657fcefed9}
#        \\strng{authorfullhash}{8ab39ee68c55046dc1f05d657fcefed9}
#        \\strng{bookauthorbibnamehash}{91a1dd4aeed3c4ec29ca74c4e778be5f}
#        \\strng{bookauthornamehash}{91a1dd4aeed3c4ec29ca74c4e778be5f}
#        \\strng{bookauthorfullhash}{91a1dd4aeed3c4ec29ca74c4e778be5f}
#        \\field{extraname}{1}
#        \\field{sortinit}{A}
# -      \\field{sortinithash}{a3dcedd53b04d1adfd5ac303ecd5e6fa}
# +      \\field{sortinithash}{d77c7cdd82ff690d4c3ef13216f92f0b}
#        \\true{uniquetitle}
#        \\true{uniquework}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{booksubtitle}{Book Subtitle}
#        \\field{booktitle}{Book Title}
#        \\field{booktitleaddon}{Book Titleaddon}
#        \\field{title}{Title of Book bit}
#        \\field{year}{2010}
#        \\field{pages}{123\\bibrangedash 126}
#        \\range{pages}{4}
#        \\verb{verbb}
#        \\verb String
#        \\endverb
#      \\endentry
#  '

#   Failed test 'crossref test (inheritance) 10'
#   at t/crossrefs.t line 850.
# --- Got
# +++ Expected
# @@ -1,29 +1,29 @@
#  '    \\entry{cr8}{incollection}{}
#        \\name{author}{1}{}{%
#          {{hash=3d449e56eb3ca1ae80dc99a18d689795}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={Firstname},
#             giveni={F\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{3d449e56eb3ca1ae80dc99a18d689795}
#        \\strng{fullhash}{3d449e56eb3ca1ae80dc99a18d689795}
#        \\strng{bibnamehash}{3d449e56eb3ca1ae80dc99a18d689795}
#        \\strng{authorbibnamehash}{3d449e56eb3ca1ae80dc99a18d689795}
#        \\strng{authornamehash}{3d449e56eb3ca1ae80dc99a18d689795}
#        \\strng{authorfullhash}{3d449e56eb3ca1ae80dc99a18d689795}
#        \\field{extraname}{4}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\true{singletitle}
#        \\true{uniquetitle}
#        \\true{uniquework}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{booktitle}{Book Title}
#        \\field{title}{Title of Collection bit}
#        \\field{year}{2010}
#        \\field{pages}{1\\bibrangedash 12}
#        \\range{pages}{12}
#      \\endentry
#  '

#   Failed test 'xref test 1'
#   at t/crossrefs.t line 851.
# --- Got
# +++ Expected
# @@ -1,27 +1,27 @@
#  '    \\entry{xr1}{inbook}{}
#        \\name{author}{1}{}{%
#          {{hash=e0ecc4fc668ee499d1afba44e1ac064d}{%
#             family={Zentrum},
#             familyi={Z\\bibinitperiod},
#             given={Zoe},
#             giveni={Z\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{e0ecc4fc668ee499d1afba44e1ac064d}
#        \\strng{fullhash}{e0ecc4fc668ee499d1afba44e1ac064d}
#        \\strng{bibnamehash}{e0ecc4fc668ee499d1afba44e1ac064d}
#        \\strng{authorbibnamehash}{e0ecc4fc668ee499d1afba44e1ac064d}
#        \\strng{authornamehash}{e0ecc4fc668ee499d1afba44e1ac064d}
#        \\strng{authorfullhash}{e0ecc4fc668ee499d1afba44e1ac064d}
#        \\field{sortinit}{Z}
# -      \\field{sortinithash}{8f7b480688e809b50b6f6577b16f3db5}
# +      \\field{sortinithash}{156173bd08b075d7295bc3e0f4735a04}
#        \\true{singletitle}
#        \\true{uniquetitle}
#        \\true{uniquework}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{origyear}{1921}
#        \\field{title}{Moods Mildly Modified}
#        \\strng{xref}{xrm}
#        \\field{origdateera}{ce}
#      \\endentry
#  '

#   Failed test 'xref test 2'
#   at t/crossrefs.t line 852.
# --- Got
# +++ Expected
# @@ -1,27 +1,27 @@
#  '    \\entry{xr2}{inbook}{}
#        \\name{author}{1}{}{%
#          {{hash=6afa09374ecfd6b394ce714d2d9709c7}{%
#             family={Instant},
#             familyi={I\\bibinitperiod},
#             given={Ian},
#             giveni={I\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{6afa09374ecfd6b394ce714d2d9709c7}
#        \\strng{fullhash}{6afa09374ecfd6b394ce714d2d9709c7}
#        \\strng{bibnamehash}{6afa09374ecfd6b394ce714d2d9709c7}
#        \\strng{authorbibnamehash}{6afa09374ecfd6b394ce714d2d9709c7}
#        \\strng{authornamehash}{6afa09374ecfd6b394ce714d2d9709c7}
#        \\strng{authorfullhash}{6afa09374ecfd6b394ce714d2d9709c7}
#        \\field{sortinit}{I}
# -      \\field{sortinithash}{9417e9a1288a9371e2691d999083ed39}
# +      \\field{sortinithash}{320bc8fe8101b9376f9f21cd507de0e8}
#        \\true{singletitle}
#        \\true{uniquetitle}
#        \\true{uniquework}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{origyear}{1926}
#        \\field{title}{Migraines Multiplying Madly}
#        \\strng{xref}{xrm}
#        \\field{origdateera}{ce}
#      \\endentry
#  '

#   Failed test 'xref test 3'
#   at t/crossrefs.t line 853.
# --- Got
# +++ Expected
# @@ -1,23 +1,23 @@
#  '    \\entry{xrm}{book}{}
#        \\name{editor}{1}{}{%
#          {{hash=809950f9b59ae207092b909a19dcb27b}{%
#             family={Prendergast},
#             familyi={P\\bibinitperiod},
#             given={Peter},
#             giveni={P\\bibinitperiod}}}%
#        }
#        \\list{publisher}{1}{%
#          {Mainstream}%
#        }
#        \\strng{editorbibnamehash}{809950f9b59ae207092b909a19dcb27b}
#        \\strng{editornamehash}{809950f9b59ae207092b909a19dcb27b}
#        \\strng{editorfullhash}{809950f9b59ae207092b909a19dcb27b}
#        \\field{sortinit}{C}
# -      \\field{sortinithash}{4c244ceae61406cdc0cc2ce1cb1ff703}
# +      \\field{sortinithash}{963e9d84a3da2344e8833203de5aed05}
#        \\true{xrefsource}
#        \\true{uniquetitle}
#        \\field{labeltitlesource}{title}
#        \\field{title}{Calligraphy, Calisthenics, Culture}
#        \\field{year}{1970}
#      \\endentry
#  '

#   Failed test 'xref test 4'
#   at t/crossrefs.t line 854.
# --- Got
# +++ Expected
# @@ -1,27 +1,27 @@
#  '    \\entry{xr3}{inbook}{}
#        \\name{author}{1}{}{%
#          {{hash=9788055665b9bb4b37c776c3f6b74f16}{%
#             family={Normal},
#             familyi={N\\bibinitperiod},
#             given={Norman},
#             giveni={N\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{9788055665b9bb4b37c776c3f6b74f16}
#        \\strng{fullhash}{9788055665b9bb4b37c776c3f6b74f16}
#        \\strng{bibnamehash}{9788055665b9bb4b37c776c3f6b74f16}
#        \\strng{authorbibnamehash}{9788055665b9bb4b37c776c3f6b74f16}
#        \\strng{authornamehash}{9788055665b9bb4b37c776c3f6b74f16}
#        \\strng{authorfullhash}{9788055665b9bb4b37c776c3f6b74f16}
#        \\field{sortinit}{N}
# -      \\field{sortinithash}{98cf339a479c0454fe09153a08675a15}
# +      \\field{sortinithash}{f7242c3ed3dc50029fca1be76c497c7c}
#        \\true{singletitle}
#        \\true{uniquetitle}
#        \\true{uniquework}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{origyear}{1923}
#        \\field{title}{Russian Regalia Revisited}
#        \\strng{xref}{xrt}
#        \\field{origdateera}{ce}
#      \\endentry
#  '

#   Failed test 'xref test 5'
#   at t/crossrefs.t line 855.
# --- Got
# +++ Expected
# @@ -1,22 +1,22 @@
#  '    \\entry{xrt}{book}{}
#        \\name{editor}{1}{}{%
#          {{hash=bf7d6b02f3e073913e5bfe5059508dd5}{%
#             family={Lunders},
#             familyi={L\\bibinitperiod},
#             given={Lucy},
#             giveni={L\\bibinitperiod}}}%
#        }
#        \\list{publisher}{1}{%
#          {Middling}%
#        }
#        \\strng{editorbibnamehash}{bf7d6b02f3e073913e5bfe5059508dd5}
#        \\strng{editornamehash}{bf7d6b02f3e073913e5bfe5059508dd5}
#        \\strng{editorfullhash}{bf7d6b02f3e073913e5bfe5059508dd5}
#        \\field{sortinit}{K}
# -      \\field{sortinithash}{d3edc18d54b9438a72c24c925bfb38f4}
# +      \\field{sortinithash}{9fd838a31ba64d981e8f44562bd33f89}
#        \\true{uniquetitle}
#        \\field{labeltitlesource}{title}
#        \\field{title}{Kings, Cork and Calculation}
#        \\field{year}{1977}
#      \\endentry
#  '

#   Failed test 'xref test 6'
#   at t/crossrefs.t line 856.
# --- Got
# +++ Expected
# @@ -1,25 +1,25 @@
#  '    \\entry{xr4}{inbook}{}
#        \\name{author}{1}{}{%
#          {{hash=7804ffef086c0c4686c235807f5cb502}{%
#             family={Mistrel},
#             familyi={M\\bibinitperiod},
#             given={Megan},
#             giveni={M\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{7804ffef086c0c4686c235807f5cb502}
#        \\strng{fullhash}{7804ffef086c0c4686c235807f5cb502}
#        \\strng{bibnamehash}{7804ffef086c0c4686c235807f5cb502}
#        \\strng{authorbibnamehash}{7804ffef086c0c4686c235807f5cb502}
#        \\strng{authornamehash}{7804ffef086c0c4686c235807f5cb502}
#        \\strng{authorfullhash}{7804ffef086c0c4686c235807f5cb502}
#        \\field{extraname}{1}
#        \\field{sortinit}{M}
# -      \\field{sortinithash}{2e5c2f51f7fa2d957f3206819bf86dc3}
# +      \\field{sortinithash}{cfd219b90152c06204fab207bc6c7cab}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{origyear}{1933}
#        \\field{title}{Lumbering Lunatics}
#        \\strng{xref}{xrn}
#        \\field{origdateera}{ce}
#      \\endentry
#  '

#   Failed test 'missing xref test'
#   at t/crossrefs.t line 858.
# --- Got
# +++ Expected
# @@ -1,24 +1,24 @@
#  '    \\entry{mxr}{inbook}{}
#        \\name{author}{1}{}{%
#          {{hash=7804ffef086c0c4686c235807f5cb502}{%
#             family={Mistrel},
#             familyi={M\\bibinitperiod},
#             given={Megan},
#             giveni={M\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{7804ffef086c0c4686c235807f5cb502}
#        \\strng{fullhash}{7804ffef086c0c4686c235807f5cb502}
#        \\strng{bibnamehash}{7804ffef086c0c4686c235807f5cb502}
#        \\strng{authorbibnamehash}{7804ffef086c0c4686c235807f5cb502}
#        \\strng{authornamehash}{7804ffef086c0c4686c235807f5cb502}
#        \\strng{authorfullhash}{7804ffef086c0c4686c235807f5cb502}
#        \\field{extraname}{2}
#        \\field{sortinit}{M}
# -      \\field{sortinithash}{2e5c2f51f7fa2d957f3206819bf86dc3}
# +      \\field{sortinithash}{cfd219b90152c06204fab207bc6c7cab}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{origyear}{1933}
#        \\field{title}{Lumbering Lunatics}
#        \\field{origdateera}{ce}
#      \\endentry
#  '

#   Failed test 'missing crossef test'
#   at t/crossrefs.t line 859.
# --- Got
# +++ Expected
# @@ -1,24 +1,24 @@
#  '    \\entry{mcr}{inbook}{}
#        \\name{author}{1}{}{%
#          {{hash=7804ffef086c0c4686c235807f5cb502}{%
#             family={Mistrel},
#             familyi={M\\bibinitperiod},
#             given={Megan},
#             giveni={M\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{7804ffef086c0c4686c235807f5cb502}
#        \\strng{fullhash}{7804ffef086c0c4686c235807f5cb502}
#        \\strng{bibnamehash}{7804ffef086c0c4686c235807f5cb502}
#        \\strng{authorbibnamehash}{7804ffef086c0c4686c235807f5cb502}
#        \\strng{authornamehash}{7804ffef086c0c4686c235807f5cb502}
#        \\strng{authorfullhash}{7804ffef086c0c4686c235807f5cb502}
#        \\field{extraname}{3}
#        \\field{sortinit}{M}
# -      \\field{sortinithash}{2e5c2f51f7fa2d957f3206819bf86dc3}
# +      \\field{sortinithash}{cfd219b90152c06204fab207bc6c7cab}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{origyear}{1933}
#        \\field{title}{Lumbering Lunatics}
#        \\field{origdateera}{ce}
#      \\endentry
#  '

#   Failed test 'cascading crossref test 1'
#   at t/crossrefs.t line 861.
# --- Got
# +++ Expected
# @@ -1,37 +1,37 @@
#  '    \\entry{ccr2}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=6268941b408d3263bddb208a54899ea9}{%
#             family={Various},
#             familyi={V\\bibinitperiod},
#             given={Vince},
#             giveni={V\\bibinitperiod}}}%
#        }
#        \\name{editor}{1}{}{%
#          {{hash=cfee758a1c82df2e26af1985e061bb0a}{%
#             family={Editor},
#             familyi={E\\bibinitperiod},
#             given={Edward},
#             giveni={E\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{6268941b408d3263bddb208a54899ea9}
#        \\strng{fullhash}{6268941b408d3263bddb208a54899ea9}
#        \\strng{bibnamehash}{6268941b408d3263bddb208a54899ea9}
#        \\strng{authorbibnamehash}{6268941b408d3263bddb208a54899ea9}
#        \\strng{authornamehash}{6268941b408d3263bddb208a54899ea9}
#        \\strng{authorfullhash}{6268941b408d3263bddb208a54899ea9}
#        \\strng{editorbibnamehash}{cfee758a1c82df2e26af1985e061bb0a}
#        \\strng{editornamehash}{cfee758a1c82df2e26af1985e061bb0a}
#        \\strng{editorfullhash}{cfee758a1c82df2e26af1985e061bb0a}
#        \\field{extraname}{1}
#        \\field{sortinit}{V}
# -      \\field{sortinithash}{02432525618c08e2b03cac47c19764af}
# +      \\field{sortinithash}{75dd7385c90b2252c3ae853a80ca853b}
#        \\true{uniquetitle}
#        \\true{uniquework}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\strng{crossref}{ccr1}
#        \\field{title}{Misc etc.}
#        \\field{year}{1923}
#        \\field{dateera}{ce}
#      \\endentry
#  '

#   Failed test 'cascading crossref test 2'
#   at t/crossrefs.t line 862.
# --- Got
# +++ Expected
# @@ -1,32 +1,32 @@
#  '    \\entry{ccr3}{inbook}{}
#        \\name{bookauthor}{1}{}{%
#          {{hash=6268941b408d3263bddb208a54899ea9}{%
#             family={Various},
#             familyi={V\\bibinitperiod},
#             given={Vince},
#             giveni={V\\bibinitperiod}}}%
#        }
#        \\name{editor}{1}{}{%
#          {{hash=cfee758a1c82df2e26af1985e061bb0a}{%
#             family={Editor},
#             familyi={E\\bibinitperiod},
#             given={Edward},
#             giveni={E\\bibinitperiod}}}%
#        }
#        \\strng{bookauthorbibnamehash}{6268941b408d3263bddb208a54899ea9}
#        \\strng{bookauthornamehash}{6268941b408d3263bddb208a54899ea9}
#        \\strng{bookauthorfullhash}{6268941b408d3263bddb208a54899ea9}
#        \\strng{editorbibnamehash}{cfee758a1c82df2e26af1985e061bb0a}
#        \\strng{editornamehash}{cfee758a1c82df2e26af1985e061bb0a}
#        \\strng{editorfullhash}{cfee758a1c82df2e26af1985e061bb0a}
#        \\field{sortinit}{P}
# -      \\field{sortinithash}{bb5b15f2db90f7aef79bb9e83defefcb}
# +      \\field{sortinithash}{8d51b3d5b78d75b54308d706b9bbe285}
#        \\true{uniquetitle}
#        \\field{labeltitlesource}{title}
#        \\field{booktitle}{Misc etc.}
#        \\strng{crossref}{ccr2}
#        \\field{title}{Perhaps, Perchance, Possibilities?}
#        \\field{year}{1911}
#        \\field{dateera}{ce}
#      \\endentry
#  '

#   Failed test 'per-entry noinherit'
#   at t/crossrefs.t line 873.
# --- Got
# +++ Expected
# @@ -1,9 +1,9 @@
#  '    \\entry{s1}{inbook}{}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\true{uniquetitle}
#        \\field{labeltitlesource}{title}
#        \\strng{crossref}{s2}
#        \\field{title}{Subtitle}
#      \\endentry
#  '

#   Failed test 'Cascading xref+crossref'
#   at t/crossrefs.t line 874.
# --- Got
# +++ Expected
# @@ -1,32 +1,32 @@
#  '    \\entry{xc2}{inbook}{}
#        \\name{author}{1}{}{%
#          {{hash=1a0f7d518cccdad859a74412ef956474}{%
#             family={Crust},
#             familyi={C\\bibinitperiod},
#             given={Xavier},
#             giveni={X\\bibinitperiod}}}%
#        }
#        \\name{bookauthor}{1}{}{%
#          {{hash=1a0f7d518cccdad859a74412ef956474}{%
#             family={Crust},
#             familyi={C\\bibinitperiod},
#             given={Xavier},
#             giveni={X\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{1a0f7d518cccdad859a74412ef956474}
#        \\strng{fullhash}{1a0f7d518cccdad859a74412ef956474}
#        \\strng{bibnamehash}{1a0f7d518cccdad859a74412ef956474}
#        \\strng{authorbibnamehash}{1a0f7d518cccdad859a74412ef956474}
#        \\strng{authornamehash}{1a0f7d518cccdad859a74412ef956474}
#        \\strng{authorfullhash}{1a0f7d518cccdad859a74412ef956474}
#        \\strng{bookauthorbibnamehash}{1a0f7d518cccdad859a74412ef956474}
#        \\strng{bookauthornamehash}{1a0f7d518cccdad859a74412ef956474}
#        \\strng{bookauthorfullhash}{1a0f7d518cccdad859a74412ef956474}
#        \\field{extraname}{2}
#        \\field{sortinit}{C}
# -      \\field{sortinithash}{4c244ceae61406cdc0cc2ce1cb1ff703}
# +      \\field{sortinithash}{963e9d84a3da2344e8833203de5aed05}
#        \\true{xrefsource}
#        \\field{labelnamesource}{author}
#        \\field{booktitle}{Title}
#      \\endentry
#  '

#   Failed test 'Blocking bad date inheritance'
#   at t/crossrefs.t line 875.
# --- Got
# +++ Expected
# @@ -1,13 +1,13 @@
#  '    \\entry{b1}{inbook}{}
#        \\field{sortinit}{2}
# -      \\field{sortinithash}{ed39bb39cf854d5250e95b1c1f94f4ed}
# +      \\field{sortinithash}{cbff857e587bcb4635511624d773949e}
#        \\strng{crossref}{b2}
#        \\field{day}{3}
#        \\field{month}{3}
#        \\field{origmonth}{3}
#        \\field{origyear}{2004}
#        \\field{year}{2004}
#        \\field{dateera}{ce}
#        \\field{origdateera}{ce}
#      \\endentry
#  '

#   Failed test 'Suppressing singletitle tracking - 1'
#   at t/crossrefs.t line 876.
# --- Got
# +++ Expected
# @@ -1,24 +1,24 @@
#  '    \\entry{sup1}{mvbook}{}
#        \\name{author}{1}{}{%
#          {{hash=556c8dba145b472e6a8598d506f7cbe2}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={Alan},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{fullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{bibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorbibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authornamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorfullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\field{extraname}{3}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\true{crossrefsource}
#        \\true{singletitle}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{Title1}
#      \\endentry
#  '

#   Failed test 'Suppressing singletitle tracking - 2'
#   at t/crossrefs.t line 877.
# --- Got
# +++ Expected
# @@ -1,25 +1,25 @@
#  '    \\entry{sup2}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=556c8dba145b472e6a8598d506f7cbe2}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={Alan},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{fullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{bibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorbibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authornamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorfullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\field{extraname}{1}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\true{singletitle}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\strng{crossref}{sup1}
#        \\field{note}{Book sup2}
#        \\field{title}{Title1}
#      \\endentry
#  '
# Looks like you failed 24 tests of 37.
t/crossrefs.t .............
Dubious, test returned 24 (wstat 6144, 0x1800)
Failed 24/37 subtests

#   Failed test 'datalist output - 1'
#   at t/datalists.t line 233.
# --- Got
# +++ Expected
# @@ -1,31 +1,31 @@
#  '    \\entry{K11}{book}{}
#        \\name{author}{1}{sortingnamekeytemplatename=snk1}{%
#          {{hash=4edc280a0ef229f9c061e3b121b17482}{%
#             family={Xanax},
#             familyi={X\\bibinitperiod},
#             given={Xavier},
#             giveni={X\\bibinitperiod}}}%
#        }
#        \\list{location}{1}{%
#          {Moscow}%
#        }
#        \\list{publisher}{1}{%
#          {Publisher}%
#        }
#        \\strng{namehash}{4edc280a0ef229f9c061e3b121b17482}
#        \\strng{fullhash}{4edc280a0ef229f9c061e3b121b17482}
#        \\strng{bibnamehash}{4edc280a0ef229f9c061e3b121b17482}
#        \\strng{authorbibnamehash}{4edc280a0ef229f9c061e3b121b17482}
#        \\strng{authornamehash}{4edc280a0ef229f9c061e3b121b17482}
#        \\strng{authorfullhash}{4edc280a0ef229f9c061e3b121b17482}
#        \\field{sortinit}{a}
# -      \\field{sortinithash}{a3dcedd53b04d1adfd5ac303ecd5e6fa}
# +      \\field{sortinithash}{d77c7cdd82ff690d4c3ef13216f92f0b}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{One}
#        \\field{year}{1983}
#        \\field{dateera}{ce}
#      \\endentry
#  '

#   Failed test 'datalist output - 2'
#   at t/datalists.t line 234.
# --- Got
# +++ Expected
# @@ -1,31 +1,31 @@
#  '    \\entry{K12}{book}{}
#        \\name{author}{1}{}{%
#          {{sortingnamekeytemplatename=snk2,hash=a846a485fc9cbb59b0ebeedd6ac637e4}{%
#             family={Allen},
#             familyi={A\\bibinitperiod},
#             given={Arthur},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\list{location}{1}{%
#          {Moscow}%
#        }
#        \\list{publisher}{1}{%
#          {Publisher}%
#        }
#        \\strng{namehash}{a846a485fc9cbb59b0ebeedd6ac637e4}
#        \\strng{fullhash}{a846a485fc9cbb59b0ebeedd6ac637e4}
#        \\strng{bibnamehash}{a846a485fc9cbb59b0ebeedd6ac637e4}
#        \\strng{authorbibnamehash}{a846a485fc9cbb59b0ebeedd6ac637e4}
#        \\strng{authornamehash}{a846a485fc9cbb59b0ebeedd6ac637e4}
#        \\strng{authorfullhash}{a846a485fc9cbb59b0ebeedd6ac637e4}
#        \\field{sortinit}{Z}
# -      \\field{sortinithash}{8f7b480688e809b50b6f6577b16f3db5}
# +      \\field{sortinithash}{156173bd08b075d7295bc3e0f4735a04}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{Two}
#        \\field{year}{1983}
#        \\field{dateera}{ce}
#      \\endentry
#  '
# Looks like you failed 2 tests of 15.
t/datalists.t .............
Dubious, test returned 2 (wstat 512, 0x200)
Failed 2/15 subtests

#   Failed test 'Date values test 13c - labelyear open-ended range'
#   at t/dateformats.t line 414.
# --- Got
# +++ Expected
# @@ -1,37 +1,37 @@
#  '    \\entry{L13}{book}{}
#        \\name{author}{2}{}{%
#          {{hash=bd051a2f7a5f377e3a62581b0e0f8577}{%
#             family={Doe},
#             familyi={D\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod}}}%
#          {{hash=df9bf04cd41245e6d23ad7543e7fd90d}{%
#             family={Abrahams},
#             familyi={A\\bibinitperiod},
#             given={Albert},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\list{publisher}{1}{%
#          {Oxford}%
#        }
#        \\strng{namehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{fullhash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{bibnamehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{authorbibnamehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{authornamehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{authorfullhash}{8c77336299b25bdada7bf8038f46722f}
#        \\field{extraname}{3}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{day}{1}
#        \\field{endyear}{}
#        \\field{month}{1}
#        \\field{title}{Title 2}
#        \\field{year}{1996}
#        \\field{dateera}{ce}
#      \\endentry
#  '

#   Failed test 'Date values test 14 - labelyear same as YEAR when ENDYEAR == YEAR'
#   at t/dateformats.t line 415.
# --- Got
# +++ Expected
# @@ -1,41 +1,41 @@
#  '    \\entry{L14}{book}{}
#        \\name{author}{2}{}{%
#          {{hash=bd051a2f7a5f377e3a62581b0e0f8577}{%
#             family={Doe},
#             familyi={D\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod}}}%
#          {{hash=df9bf04cd41245e6d23ad7543e7fd90d}{%
#             family={Abrahams},
#             familyi={A\\bibinitperiod},
#             given={Albert},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\list{publisher}{1}{%
#          {Oxford}%
#        }
#        \\strng{namehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{fullhash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{bibnamehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{authorbibnamehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{authornamehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{authorfullhash}{8c77336299b25bdada7bf8038f46722f}
#        \\field{extraname}{4}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\field{extradate}{3}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{day}{10}
#        \\field{endday}{12}
#        \\field{endmonth}{12}
#        \\field{endyear}{1996}
#        \\field{month}{12}
#        \\field{title}{Title 2}
#        \\field{year}{1996}
#        \\field{enddateera}{ce}
#        \\field{dateera}{ce}
#      \\endentry
#  '

#   Failed test 'Date values test 15 - labelyear should be undef, no DATE or YEAR'
#   at t/dateformats.t line 416.
# --- Got
# +++ Expected
# @@ -1,32 +1,32 @@
#  '    \\entry{L15}{book}{}
#        \\name{author}{2}{}{%
#          {{hash=bd051a2f7a5f377e3a62581b0e0f8577}{%
#             family={Doe},
#             familyi={D\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod}}}%
#          {{hash=df9bf04cd41245e6d23ad7543e7fd90d}{%
#             family={Abrahams},
#             familyi={A\\bibinitperiod},
#             given={Albert},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\list{publisher}{1}{%
#          {Oxford}%
#        }
#        \\strng{namehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{fullhash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{bibnamehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{authorbibnamehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{authornamehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{authorfullhash}{8c77336299b25bdada7bf8038f46722f}
#        \\field{extraname}{12}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\field{extradate}{4}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{Title 2}
#        \\warn{\\item Datamodel: Entry \'L15\' (dateformats.bib): Missing mandatory field - one of \'date, year\' must be defined}
#      \\endentry
#  '

#   Failed test 'Date values test 16a - labelyear = EVENTYEAR value when YEAR is (mistakenly) missing'
#   at t/dateformats.t line 428.
# --- Got
# +++ Expected
# @@ -1,38 +1,38 @@
#  '    \\entry{L16}{proceedings}{}
#        \\name{editor}{2}{}{%
#          {{hash=bd051a2f7a5f377e3a62581b0e0f8577}{%
#             family={Doe},
#             familyi={D\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod}}}%
#          {{hash=df9bf04cd41245e6d23ad7543e7fd90d}{%
#             family={Abrahams},
#             familyi={A\\bibinitperiod},
#             given={Albert},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\list{publisher}{1}{%
#          {Oxford}%
#        }
#        \\strng{namehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{fullhash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{bibnamehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{editorbibnamehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{editornamehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{editorfullhash}{8c77336299b25bdada7bf8038f46722f}
#        \\field{extraname}{13}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\field{extradate}{7}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{event}
#        \\field{labelnamesource}{editor}
#        \\field{labeltitlesource}{title}
#        \\field{eventday}{1}
#        \\field{eventmonth}{1}
#        \\field{eventyear}{1996}
#        \\field{title}{Title 2}
#        \\field{eventdateera}{ce}
#        \\warn{\\item Datamodel: Entry \'L16\' (dateformats.bib): Missing mandatory field - one of \'date, year\' must be defined}
#      \\endentry
#  '

#   Failed test 'Date values test 17a - labelyear = YEAR value when ENDYEAR is the same and ORIGYEAR is also present'
#   at t/dateformats.t line 430.
# --- Got
# +++ Expected
# @@ -1,58 +1,58 @@
#  '    \\entry{L17}{proceedings}{}
#        \\name{editor}{2}{}{%
#          {{hash=bd051a2f7a5f377e3a62581b0e0f8577}{%
#             family={Doe},
#             familyi={D\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod}}}%
#          {{hash=df9bf04cd41245e6d23ad7543e7fd90d}{%
#             family={Abrahams},
#             familyi={A\\bibinitperiod},
#             given={Albert},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\list{publisher}{1}{%
#          {Oxford}%
#        }
#        \\strng{namehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{fullhash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{bibnamehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{editorbibnamehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{editornamehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{editorfullhash}{8c77336299b25bdada7bf8038f46722f}
#        \\field{extraname}{5}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\field{extradate}{4}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{editor}
#        \\field{labeltitlesource}{title}
#        \\field{day}{10}
#        \\field{endday}{12}
#        \\field{endmonth}{12}
#        \\field{endyear}{1996}
#        \\field{eventday}{10}
#        \\field{eventendday}{12}
#        \\field{eventendmonth}{12}
#        \\field{eventendyear}{2004}
#        \\field{eventmonth}{12}
#        \\field{eventyear}{1998}
#        \\field{month}{12}
#        \\field{origday}{10}
#        \\field{origendday}{12}
#        \\field{origendmonth}{12}
#        \\field{origendyear}{1998}
#        \\field{origmonth}{12}
#        \\field{origyear}{1998}
#        \\field{pubstate}{inpress}
#        \\field{title}{Title 2}
#        \\field{year}{1996}
#        \\field{enddateera}{ce}
#        \\field{dateera}{ce}
#        \\field{eventenddateera}{ce}
#        \\field{eventdateera}{ce}
#        \\field{origenddateera}{ce}
#        \\field{origdateera}{ce}
#      \\endentry
#  '

#   Failed test 'Date values test 17c - labelyear = ORIGYEAR value when ENDORIGYEAR is the same and YEAR is also present'
#   at t/dateformats.t line 441.
# --- Got
# +++ Expected
# @@ -1,57 +1,57 @@
#  '    \\entry{L17}{proceedings}{}
#        \\name{editor}{2}{}{%
#          {{hash=bd051a2f7a5f377e3a62581b0e0f8577}{%
#             family={Doe},
#             familyi={D\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod}}}%
#          {{hash=df9bf04cd41245e6d23ad7543e7fd90d}{%
#             family={Abrahams},
#             familyi={A\\bibinitperiod},
#             given={Albert},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\list{publisher}{1}{%
#          {Oxford}%
#        }
#        \\strng{namehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{fullhash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{bibnamehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{editorbibnamehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{editornamehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{editorfullhash}{8c77336299b25bdada7bf8038f46722f}
#        \\field{extraname}{5}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{orig}
#        \\field{labelnamesource}{editor}
#        \\field{labeltitlesource}{title}
#        \\field{day}{10}
#        \\field{endday}{12}
#        \\field{endmonth}{12}
#        \\field{endyear}{1996}
#        \\field{eventday}{10}
#        \\field{eventendday}{12}
#        \\field{eventendmonth}{12}
#        \\field{eventendyear}{2004}
#        \\field{eventmonth}{12}
#        \\field{eventyear}{1998}
#        \\field{month}{12}
#        \\field{origday}{10}
#        \\field{origendday}{12}
#        \\field{origendmonth}{12}
#        \\field{origendyear}{1998}
#        \\field{origmonth}{12}
#        \\field{origyear}{1998}
#        \\field{pubstate}{inpress}
#        \\field{title}{Title 2}
#        \\field{year}{1996}
#        \\field{enddateera}{ce}
#        \\field{dateera}{ce}
#        \\field{eventenddateera}{ce}
#        \\field{eventdateera}{ce}
#        \\field{origenddateera}{ce}
#        \\field{origdateera}{ce}
#      \\endentry
#  '

#   Failed test 'Date values test 17e - labelyear = ORIGYEAR-ORIGENDYEAR'
#   at t/dateformats.t line 453.
# --- Got
# +++ Expected
# @@ -1,57 +1,57 @@
#  '    \\entry{L17}{proceedings}{}
#        \\name{editor}{2}{}{%
#          {{hash=bd051a2f7a5f377e3a62581b0e0f8577}{%
#             family={Doe},
#             familyi={D\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod}}}%
#          {{hash=df9bf04cd41245e6d23ad7543e7fd90d}{%
#             family={Abrahams},
#             familyi={A\\bibinitperiod},
#             given={Albert},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\list{publisher}{1}{%
#          {Oxford}%
#        }
#        \\strng{namehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{fullhash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{bibnamehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{editorbibnamehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{editornamehash}{8c77336299b25bdada7bf8038f46722f}
#        \\strng{editorfullhash}{8c77336299b25bdada7bf8038f46722f}
#        \\field{extraname}{5}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{event}
#        \\field{labelnamesource}{editor}
#        \\field{labeltitlesource}{title}
#        \\field{day}{10}
#        \\field{endday}{12}
#        \\field{endmonth}{12}
#        \\field{endyear}{1996}
#        \\field{eventday}{10}
#        \\field{eventendday}{12}
#        \\field{eventendmonth}{12}
#        \\field{eventendyear}{2004}
#        \\field{eventmonth}{12}
#        \\field{eventyear}{1998}
#        \\field{month}{12}
#        \\field{origday}{10}
#        \\field{origendday}{12}
#        \\field{origendmonth}{12}
#        \\field{origendyear}{1998}
#        \\field{origmonth}{12}
#        \\field{origyear}{1998}
#        \\field{pubstate}{inpress}
#        \\field{title}{Title 2}
#        \\field{year}{1996}
#        \\field{enddateera}{ce}
#        \\field{dateera}{ce}
#        \\field{eventenddateera}{ce}
#        \\field{eventdateera}{ce}
#        \\field{origenddateera}{ce}
#        \\field{origdateera}{ce}
#      \\endentry
#  '

#   Failed test 'Date meta information - 1'
#   at t/dateformats.t line 882.
# --- Got
# +++ Expected
# @@ -1,32 +1,32 @@
#  '    \\entry{era1}{article}{}
#        \\name{author}{1}{}{%
#          {{hash=556c8dba145b472e6a8598d506f7cbe2}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={Alan},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{fullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{bibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorbibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authornamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorfullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\field{extraname}{9}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{journaltitle}{Journal Title}
#        \\field{month}{2}
#        \\field{origendyear}{219}
#        \\field{origyear}{221}
#        \\field{title}{Title}
#        \\field{year}{379}
#        \\field{dateera}{bce}
#        \\field{origenddateera}{bce}
#        \\field{origdateera}{bce}
#      \\endentry
#  '

#   Failed test 'Date meta information - 2'
#   at t/dateformats.t line 883.
# --- Got
# +++ Expected
# @@ -1,33 +1,33 @@
#  '    \\entry{era2}{inproceedings}{}
#        \\name{author}{1}{}{%
#          {{hash=556c8dba145b472e6a8598d506f7cbe2}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={Alan},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{fullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{bibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorbibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authornamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorfullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\field{extraname}{10}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{booktitle}{Book Title}
#        \\field{eventyear}{249}
#        \\field{origendyear}{44}
#        \\field{origyear}{49}
#        \\field{title}{Title}
#        \\field{year}{197}
#        \\field{dateera}{bce}
#        \\field{eventdateera}{bce}
#        \\field{origenddateera}{bce}
#        \\field{origdateera}{bce}
#      \\endentry
#  '

#   Failed test 'Date meta information - 3'
#   at t/dateformats.t line 884.
# --- Got
# +++ Expected
# @@ -1,33 +1,33 @@
#  '    \\entry{era3}{inproceedings}{}
#        \\name{author}{1}{}{%
#          {{hash=556c8dba145b472e6a8598d506f7cbe2}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={Alan},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{fullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{bibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorbibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authornamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorfullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\field{extraname}{11}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{booktitle}{Book Title}
#        \\field{eventday}{2}
#        \\field{eventmonth}{3}
#        \\field{eventyear}{250}
#        \\field{month}{2}
#        \\field{title}{Title}
#        \\field{year}{196}
#        \\field{dateera}{bce}
#        \\true{eventdatejulian}
#        \\field{eventdateera}{ce}
#      \\endentry
#  '

#   Failed test 'Date meta information - 4'
#   at t/dateformats.t line 885.
# --- Got
# +++ Expected
# @@ -1,41 +1,41 @@
#  '    \\entry{era4}{inproceedings}{}
#        \\name{author}{1}{}{%
#          {{hash=556c8dba145b472e6a8598d506f7cbe2}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={Alan},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{fullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{bibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorbibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authornamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorfullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\field{extraname}{6}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{booktitle}{Book Title}
#        \\field{eventyear}{1565}
#        \\field{origendyear}{1488}
#        \\field{origyear}{1487}
#        \\field{title}{Title}
#        \\field{urlendyear}{1490}
#        \\field{urlyear}{1487}
#        \\field{year}{1034}
#        \\true{datecirca}
#        \\field{dateera}{ce}
#        \\true{eventdateuncertain}
#        \\field{eventdateera}{ce}
#        \\true{origenddatecirca}
#        \\field{origenddateera}{ce}
#        \\field{origdateera}{ce}
#        \\true{urldatecirca}
#        \\field{urlenddateera}{ce}
#        \\field{urldateera}{ce}
#      \\endentry
#  '

#   Failed test 'Range - 1'
#   at t/dateformats.t line 888.
# --- Got
# +++ Expected
# @@ -1,40 +1,40 @@
#  '    \\entry{range1}{inproceedings}{}
#        \\name{author}{1}{}{%
#          {{hash=556c8dba145b472e6a8598d506f7cbe2}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={Alan},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{fullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{bibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorbibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authornamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorfullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\field{extraname}{7}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{extradate}{1}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{booktitle}{Book Title}
#        \\field{endyear}{}
#        \\field{eventendyear}{}
#        \\field{eventyear}{1565}
#        \\field{origendyear}{}
#        \\field{origyear}{2000}
#        \\field{title}{Title}
#        \\field{urlendyear}{1034}
#        \\field{urlyear}{}
#        \\field{year}{1034}
#        \\true{enddateunknown}
#        \\field{dateera}{ce}
#        \\field{eventdateera}{ce}
#        \\field{origdateera}{ce}
#        \\true{urldateunknown}
#        \\field{urlenddateera}{ce}
#      \\endentry
#  '

#   Failed test 'Range - 2'
#   at t/dateformats.t line 889.
# --- Got
# +++ Expected
# @@ -1,40 +1,40 @@
#  '    \\entry{range2}{inproceedings}{}
#        \\name{author}{1}{}{%
#          {{hash=556c8dba145b472e6a8598d506f7cbe2}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={Alan},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{fullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{bibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorbibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authornamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorfullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\field{extraname}{8}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{extradate}{2}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{booktitle}{Book Title}
#        \\field{endyear}{}
#        \\field{eventendyear}{1565}
#        \\field{eventyear}{}
#        \\field{origendyear}{2000}
#        \\field{origyear}{}
#        \\field{title}{Title}
#        \\field{urlendyear}{1034}
#        \\field{urlyear}{}
#        \\field{year}{1034}
#        \\true{enddateunknown}
#        \\field{dateera}{ce}
#        \\field{eventenddateera}{ce}
#        \\field{origenddateera}{ce}
#        \\true{urldateunknown}
#        \\field{urlenddateera}{ce}
#      \\endentry
#  '

#   Failed test 'Seasons - 1'
#   at t/dateformats.t line 892.
# --- Got
# +++ Expected
# @@ -1,31 +1,31 @@
#  '    \\entry{season1}{inproceedings}{}
#        \\name{author}{1}{}{%
#          {{hash=556c8dba145b472e6a8598d506f7cbe2}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={Alan},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{fullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{bibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorbibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authornamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorfullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\field{extraname}{1}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{booktitle}{Book Title}
#        \\field{eventseason}{autumn}
#        \\field{eventyear}{2002}
#        \\field{season}{spring}
#        \\field{title}{Title}
#        \\field{year}{2003}
#        \\field{dateera}{ce}
#        \\field{eventdateera}{ce}
#      \\endentry
#  '

#   Failed test 'Unspecified - 1'
#   at t/dateformats.t line 895.
# --- Got
# +++ Expected
# @@ -1,51 +1,51 @@
#  '    \\entry{unspec1}{inproceedings}{}
#        \\name{author}{1}{}{%
#          {{hash=556c8dba145b472e6a8598d506f7cbe2}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={Alan},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{fullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{bibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorbibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authornamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorfullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\field{extraname}{4}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{booktitle}{Book Title}
#        \\field{endyear}{1999}
#        \\field{eventendyear}{1999}
#        \\field{eventyear}{1900}
#        \\field{origendmonth}{12}
#        \\field{origendyear}{1999}
#        \\field{origmonth}{1}
#        \\field{origyear}{1999}
#        \\field{title}{Title}
#        \\field{urlday}{1}
#        \\field{urlendday}{31}
#        \\field{urlendmonth}{1}
#        \\field{urlendyear}{1999}
#        \\field{urlmonth}{1}
#        \\field{urlyear}{1999}
#        \\field{year}{1990}
#        \\field{dateunspecified}{yearindecade}
#        \\field{enddateera}{ce}
#        \\field{dateera}{ce}
#        \\field{eventdateunspecified}{yearincentury}
#        \\field{eventenddateera}{ce}
#        \\field{eventdateera}{ce}
#        \\field{origdateunspecified}{monthinyear}
#        \\field{origenddateera}{ce}
#        \\field{origdateera}{ce}
#        \\field{urldateunspecified}{dayinmonth}
#        \\field{urlenddateera}{ce}
#        \\field{urldateera}{ce}
#      \\endentry
#  '

#   Failed test 'Unspecified - 2'
#   at t/dateformats.t line 896.
# --- Got
# +++ Expected
# @@ -1,34 +1,34 @@
#  '    \\entry{unspec2}{article}{}
#        \\name{author}{1}{}{%
#          {{hash=556c8dba145b472e6a8598d506f7cbe2}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={Alan},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{fullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{bibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorbibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authornamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorfullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\field{extraname}{3}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{day}{1}
#        \\field{endday}{31}
#        \\field{endmonth}{12}
#        \\field{endyear}{1999}
#        \\field{journaltitle}{Journal Title}
#        \\field{month}{1}
#        \\field{title}{Title}
#        \\field{year}{1999}
#        \\field{dateunspecified}{dayinyear}
#        \\field{enddateera}{ce}
#        \\field{dateera}{ce}
#      \\endentry
#  '

#   Failed test 'Times - 1'
#   at t/dateformats.t line 899.
# --- Got
# +++ Expected
# @@ -1,48 +1,48 @@
#  '    \\entry{time1}{article}{}
#        \\name{author}{1}{}{%
#          {{hash=556c8dba145b472e6a8598d506f7cbe2}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={Alan},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{fullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{bibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorbibnamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authornamehash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\strng{authorfullhash}{556c8dba145b472e6a8598d506f7cbe2}
#        \\field{extraname}{2}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{day}{3}
#        \\field{hour}{15}
#        \\field{journaltitle}{Journal Title}
#        \\field{minute}{0}
#        \\field{month}{1}
#        \\field{origday}{3}
#        \\field{orighour}{17}
#        \\field{origminute}{7}
#        \\field{origmonth}{1}
#        \\field{origsecond}{34}
#        \\field{origtimezone}{Z}
#        \\field{origyear}{2001}
#        \\field{second}{0}
#        \\field{title}{Title}
#        \\field{urlday}{3}
#        \\field{urlhour}{17}
#        \\field{urlminute}{7}
#        \\field{urlmonth}{1}
#        \\field{urlsecond}{34}
#        \\field{urltimezone}{+05\\bibtzminsep 00}
#        \\field{urlyear}{2001}
#        \\field{year}{2001}
#        \\field{dateera}{ce}
#        \\field{origdateera}{ce}
#        \\field{urldateera}{ce}
#      \\endentry
#  '
# Looks like you failed 17 tests of 47.
t/dateformats.t ...........
Dubious, test returned 17 (wstat 4352, 0x1100)
Failed 17/47 subtests
t/dm-constraints.t ........ ok

#   Failed test 'latin9 .bib -> UTF-8 .bbl'
#   at t/encoding.t line 246.
# --- Got
# +++ Expected
# @@ -1,29 +1,29 @@
#  '    \\entry{testŠ}{book}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=06a47edae2e847800cfd78323a0e6be8}{%
#             family={Encalcer},
#             familyi={E\\bibinitperiod},
#             given={Edward},
#             giveni={E\\bibinitperiod},
#             givenun=0}}%
#        }
#        \\list{publisher}{1}{%
#          {A press}%
#        }
#        \\strng{namehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{fullhash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{bibnamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authorbibnamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authornamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authorfullhash}{06a47edae2e847800cfd78323a0e6be8}
#        \\field{labelalpha}{Enc99}
#        \\field{sortinit}{E}
# -      \\field{sortinithash}{c554bd1a0b76ea92b9f105fe36d9c7b0}
# +      \\field{sortinithash}{f615fb9c6fba11c6f962fb3fd599810e}
#        \\field{labeldatesource}{year}
#        \\true{singletitle}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{Šome title}
#        \\field{year}{1999}
#      \\endentry
#  '

#   Failed test 'UTF-8 .bib -> UTF-8 .bbl'
#   at t/encoding.t line 261.
# --- Got
# +++ Expected
# @@ -1,29 +1,29 @@
#  '    \\entry{testŠ}{book}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=06a47edae2e847800cfd78323a0e6be8}{%
#             family={Encalcer},
#             familyi={E\\bibinitperiod},
#             given={Edward},
#             giveni={E\\bibinitperiod},
#             givenun=0}}%
#        }
#        \\list{publisher}{1}{%
#          {A press}%
#        }
#        \\strng{namehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{fullhash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{bibnamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authorbibnamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authornamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authorfullhash}{06a47edae2e847800cfd78323a0e6be8}
#        \\field{labelalpha}{Enc99}
#        \\field{sortinit}{E}
# -      \\field{sortinithash}{c554bd1a0b76ea92b9f105fe36d9c7b0}
# +      \\field{sortinithash}{f615fb9c6fba11c6f962fb3fd599810e}
#        \\field{labeldatesource}{year}
#        \\true{singletitle}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{Šome title}
#        \\field{year}{1999}
#      \\endentry
#  '

#   Failed test 'UTF-8 .bib -> latin1 .bbl'
#   at t/encoding.t line 276.
# --- Got
# +++ Expected
# @@ -1,29 +1,29 @@
#  '    \\entry{test}{book}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=06a47edae2e847800cfd78323a0e6be8}{%
#             family={Encalcer},
#             familyi={E\\bibinitperiod},
#             given={Edward},
#             giveni={E\\bibinitperiod},
#             givenun=0}}%
#        }
#        \\list{publisher}{1}{%
#          {A press}%
#        }
#        \\strng{namehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{fullhash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{bibnamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authorbibnamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authornamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authorfullhash}{06a47edae2e847800cfd78323a0e6be8}
#        \\field{labelalpha}{Enc99}
#        \\field{sortinit}{E}
# -      \\field{sortinithash}{c554bd1a0b76ea92b9f105fe36d9c7b0}
# +      \\field{sortinithash}{f615fb9c6fba11c6f962fb3fd599810e}
#        \\field{labeldatesource}{year}
#        \\true{singletitle}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{� titl�}
#        \\field{year}{1999}
#      \\endentry
#  '

#   Failed test 'UTF-8 .bib -> UTF-8 .bbl, safechars'
#   at t/encoding.t line 292.
# --- Got
# +++ Expected
# @@ -1,29 +1,29 @@
#  '    \\entry{test}{book}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=06a47edae2e847800cfd78323a0e6be8}{%
#             family={Encalcer},
#             familyi={E\\bibinitperiod},
#             given={Edward},
#             giveni={E\\bibinitperiod},
#             givenun=0}}%
#        }
#        \\list{publisher}{1}{%
#          {A press}%
#        }
#        \\strng{namehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{fullhash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{bibnamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authorbibnamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authornamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authorfullhash}{06a47edae2e847800cfd78323a0e6be8}
#        \\field{labelalpha}{Enc99}
#        \\field{sortinit}{E}
# -      \\field{sortinithash}{c554bd1a0b76ea92b9f105fe36d9c7b0}
# +      \\field{sortinithash}{f615fb9c6fba11c6f962fb3fd599810e}
#        \\field{labeldatesource}{year}
#        \\true{singletitle}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{↑\\`{a} titl\\\'{e}}
#        \\field{year}{1999}
#      \\endentry
#  '

#   Failed test 'UTF-8 .bib -> UTF-8 .bbl, output_safecharsset=full'
#   at t/encoding.t line 309.
# --- Got
# +++ Expected
# @@ -1,29 +1,29 @@
#  '    \\entry{test}{book}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=06a47edae2e847800cfd78323a0e6be8}{%
#             family={Encalcer},
#             familyi={E\\bibinitperiod},
#             given={Edward},
#             giveni={E\\bibinitperiod},
#             givenun=0}}%
#        }
#        \\list{publisher}{1}{%
#          {A press}%
#        }
#        \\strng{namehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{fullhash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{bibnamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authorbibnamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authornamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authorfullhash}{06a47edae2e847800cfd78323a0e6be8}
#        \\field{labelalpha}{Enc99}
#        \\field{sortinit}{E}
# -      \\field{sortinithash}{c554bd1a0b76ea92b9f105fe36d9c7b0}
# +      \\field{sortinithash}{f615fb9c6fba11c6f962fb3fd599810e}
#        \\field{labeldatesource}{year}
#        \\true{singletitle}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{{$\\uparrow$}\\`{a} titl\\\'{e}}
#        \\field{year}{1999}
#      \\endentry
#  '

#   Failed test 'UTF-8 .bib -> latin9 .bbl'
#   at t/encoding.t line 325.
# --- Got
# +++ Expected
# @@ -1,29 +1,29 @@
#  '    \\entry{test�}{book}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=06a47edae2e847800cfd78323a0e6be8}{%
#             family={Encalcer},
#             familyi={E\\bibinitperiod},
#             given={Edward},
#             giveni={E\\bibinitperiod},
#             givenun=0}}%
#        }
#        \\list{publisher}{1}{%
#          {A press}%
#        }
#        \\strng{namehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{fullhash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{bibnamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authorbibnamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authornamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authorfullhash}{06a47edae2e847800cfd78323a0e6be8}
#        \\field{labelalpha}{Enc99}
#        \\field{sortinit}{E}
# -      \\field{sortinithash}{c554bd1a0b76ea92b9f105fe36d9c7b0}
# +      \\field{sortinithash}{f615fb9c6fba11c6f962fb3fd599810e}
#        \\field{labeldatesource}{year}
#        \\true{singletitle}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{�ome title}
#        \\field{year}{1999}
#      \\endentry
#  '

#   Failed test 'latin1 .bib -> CP1252 .bbl'
#   at t/encoding.t line 340.
# --- Got
# +++ Expected
# @@ -1,29 +1,29 @@
#  '    \\entry{test1}{book}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=06a47edae2e847800cfd78323a0e6be8}{%
#             family={Encalcer},
#             familyi={E\\bibinitperiod},
#             given={Edward},
#             giveni={E\\bibinitperiod},
#             givenun=0}}%
#        }
#        \\list{publisher}{1}{%
#          {A press}%
#        }
#        \\strng{namehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{fullhash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{bibnamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authorbibnamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authornamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authorfullhash}{06a47edae2e847800cfd78323a0e6be8}
#        \\field{labelalpha}{Enc99}
#        \\field{sortinit}{E}
# -      \\field{sortinithash}{c554bd1a0b76ea92b9f105fe36d9c7b0}
# +      \\field{sortinithash}{f615fb9c6fba11c6f962fb3fd599810e}
#        \\field{labeldatesource}{year}
#        \\true{singletitle}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{S�me title}
#        \\field{year}{1999}
#      \\endentry
#  '

#   Failed test 'latin2 .bib -> latin3 .bbl'
#   at t/encoding.t line 355.
# --- Got
# +++ Expected
# @@ -1,29 +1,29 @@
#  '    \\entry{test1}{book}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=06a47edae2e847800cfd78323a0e6be8}{%
#             family={Encalcer},
#             familyi={E\\bibinitperiod},
#             given={Edward},
#             giveni={E\\bibinitperiod},
#             givenun=0}}%
#        }
#        \\list{publisher}{1}{%
#          {A press}%
#        }
#        \\strng{namehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{fullhash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{bibnamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authorbibnamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authornamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authorfullhash}{06a47edae2e847800cfd78323a0e6be8}
#        \\field{labelalpha}{Enc99}
#        \\field{sortinit}{E}
# -      \\field{sortinithash}{c554bd1a0b76ea92b9f105fe36d9c7b0}
# +      \\field{sortinithash}{f615fb9c6fba11c6f962fb3fd599810e}
#        \\field{labeldatesource}{year}
#        \\true{singletitle}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{�ome title}
#        \\field{year}{1999}
#      \\endentry
#  '

#   Failed test 'latin1 .bib -> applemacce (custom alias) .bbl'
#   at t/encoding.t line 390.
# --- Got
# +++ Expected
# @@ -1,29 +1,29 @@
#  '    \\entry{test1}{book}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=06a47edae2e847800cfd78323a0e6be8}{%
#             family={Encalcer},
#             familyi={E\\bibinitperiod},
#             given={Edward},
#             giveni={E\\bibinitperiod},
#             givenun=0}}%
#        }
#        \\list{publisher}{1}{%
#          {A press}%
#        }
#        \\strng{namehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{fullhash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{bibnamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authorbibnamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authornamehash}{06a47edae2e847800cfd78323a0e6be8}
#        \\strng{authorfullhash}{06a47edae2e847800cfd78323a0e6be8}
#        \\field{labelalpha}{Enc99}
#        \\field{sortinit}{E}
# -      \\field{sortinithash}{c554bd1a0b76ea92b9f105fe36d9c7b0}
# +      \\field{sortinithash}{f615fb9c6fba11c6f962fb3fd599810e}
#        \\field{labeldatesource}{year}
#        \\true{singletitle}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{S�me title}
#        \\field{year}{1999}
#      \\endentry
#  '
# Looks like you failed 9 tests of 10.
t/encoding.t ..............
Dubious, test returned 9 (wstat 2304, 0x900)
Failed 9/10 subtests
t/extradate.t ............. ok
t/extratitle.t ............ ok
t/extratitleyear.t ........ ok
t/full-bbl.t .............. skipped: BIBER_DEV_TESTS not set
t/full-bblxml.t ........... skipped: BIBER_DEV_TESTS not set
t/full-bibtex.t ........... skipped: BIBER_DEV_TESTS not set
t/full-dot.t .............. skipped: BIBER_DEV_TESTS not set
t/labelalpha.t ............ ok
t/labelalphaname.t ........ ok
t/labelname.t ............. ok

#   Failed test 'First Last'
#   at t/names.t line 928.
# --- Got
# +++ Expected
# @@ -1,19 +1,19 @@
#  '    \\entry{L1}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=72287a68c1714cb1b9f4ab9e03a88b96}{%
#             family={Adler},
#             familyi={A\\bibinitperiod},
#             given={Alfred},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{72287a68c1714cb1b9f4ab9e03a88b96}
#        \\strng{fullhash}{72287a68c1714cb1b9f4ab9e03a88b96}
#        \\strng{bibnamehash}{72287a68c1714cb1b9f4ab9e03a88b96}
#        \\strng{authorbibnamehash}{72287a68c1714cb1b9f4ab9e03a88b96}
#        \\strng{authornamehash}{72287a68c1714cb1b9f4ab9e03a88b96}
#        \\strng{authorfullhash}{72287a68c1714cb1b9f4ab9e03a88b96}
#        \\field{sortinit}{A}
# -      \\field{sortinithash}{a3dcedd53b04d1adfd5ac303ecd5e6fa}
# +      \\field{sortinithash}{d77c7cdd82ff690d4c3ef13216f92f0b}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'First Initial. Last'
#   at t/names.t line 929.
# --- Got
# +++ Expected
# @@ -1,19 +1,19 @@
#  '    \\entry{L2}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=2098d59d0f19a2e003ee06c1aa750d57}{%
#             family={Bull},
#             familyi={B\\bibinitperiod},
#             given={Bertie\\bibnamedelima B.},
#             giveni={B\\bibinitperiod\\bibinitdelim B\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{2098d59d0f19a2e003ee06c1aa750d57}
#        \\strng{fullhash}{2098d59d0f19a2e003ee06c1aa750d57}
#        \\strng{bibnamehash}{2098d59d0f19a2e003ee06c1aa750d57}
#        \\strng{authorbibnamehash}{2098d59d0f19a2e003ee06c1aa750d57}
#        \\strng{authornamehash}{2098d59d0f19a2e003ee06c1aa750d57}
#        \\strng{authorfullhash}{2098d59d0f19a2e003ee06c1aa750d57}
#        \\field{sortinit}{B}
# -      \\field{sortinithash}{8de16967003c7207dae369d874f1456e}
# +      \\field{sortinithash}{276475738cc058478c1677046f857703}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Initial. Initial. Last'
#   at t/names.t line 930.
# --- Got
# +++ Expected
# @@ -1,19 +1,19 @@
#  '    \\entry{L3}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=c8b06fe88bde128b25eb0b3b1cc5837c}{%
#             family={Crop},
#             familyi={C\\bibinitperiod},
#             given={C.\\bibnamedelimi Z.},
#             giveni={C\\bibinitperiod\\bibinitdelim Z\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{c8b06fe88bde128b25eb0b3b1cc5837c}
#        \\strng{fullhash}{c8b06fe88bde128b25eb0b3b1cc5837c}
#        \\strng{bibnamehash}{c8b06fe88bde128b25eb0b3b1cc5837c}
#        \\strng{authorbibnamehash}{c8b06fe88bde128b25eb0b3b1cc5837c}
#        \\strng{authornamehash}{c8b06fe88bde128b25eb0b3b1cc5837c}
#        \\strng{authorfullhash}{c8b06fe88bde128b25eb0b3b1cc5837c}
#        \\field{sortinit}{C}
# -      \\field{sortinithash}{4c244ceae61406cdc0cc2ce1cb1ff703}
# +      \\field{sortinithash}{963e9d84a3da2344e8833203de5aed05}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'First Initial Last'
#   at t/names.t line 931.
# --- Got
# +++ Expected
# @@ -1,19 +1,19 @@
#  '    \\entry{L4}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=5ec958b850c0c2de7de7c42c84b9c419}{%
#             family={Decket},
#             familyi={D\\bibinitperiod},
#             given={Derek\\bibnamedelima D},
#             giveni={D\\bibinitperiod\\bibinitdelim D\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{5ec958b850c0c2de7de7c42c84b9c419}
#        \\strng{fullhash}{5ec958b850c0c2de7de7c42c84b9c419}
#        \\strng{bibnamehash}{5ec958b850c0c2de7de7c42c84b9c419}
#        \\strng{authorbibnamehash}{5ec958b850c0c2de7de7c42c84b9c419}
#        \\strng{authornamehash}{5ec958b850c0c2de7de7c42c84b9c419}
#        \\strng{authorfullhash}{5ec958b850c0c2de7de7c42c84b9c419}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'First prefix Last'
#   at t/names.t line 932.
# --- Got
# +++ Expected
# @@ -1,21 +1,21 @@
#  '    \\entry{L5}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=c6b9d281cc1ff3f35570f76f463d4244}{%
#             family={Eel},
#             familyi={E\\bibinitperiod},
#             given={Egbert},
#             giveni={E\\bibinitperiod},
#             prefix={von},
#             prefixi={v\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{c6b9d281cc1ff3f35570f76f463d4244}
#        \\strng{fullhash}{c6b9d281cc1ff3f35570f76f463d4244}
#        \\strng{bibnamehash}{c6b9d281cc1ff3f35570f76f463d4244}
#        \\strng{authorbibnamehash}{c6b9d281cc1ff3f35570f76f463d4244}
#        \\strng{authornamehash}{c6b9d281cc1ff3f35570f76f463d4244}
#        \\strng{authorfullhash}{c6b9d281cc1ff3f35570f76f463d4244}
#        \\field{sortinit}{v}
# -      \\field{sortinithash}{02432525618c08e2b03cac47c19764af}
# +      \\field{sortinithash}{75dd7385c90b2252c3ae853a80ca853b}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'First prefix prefix Last'
#   at t/names.t line 933.
# --- Got
# +++ Expected
# @@ -1,21 +1,21 @@
#  '    \\entry{L6}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=5fd24d3d1608a310ec205a6b201a5495}{%
#             family={Frome},
#             familyi={F\\bibinitperiod},
#             given={Francis},
#             giveni={F\\bibinitperiod},
#             prefix={van\\bibnamedelimb der\\bibnamedelima valt},
#             prefixi={v\\bibinitperiod\\bibinitdelim d\\bibinitperiod\\bibinitdelim v\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{5fd24d3d1608a310ec205a6b201a5495}
#        \\strng{fullhash}{5fd24d3d1608a310ec205a6b201a5495}
#        \\strng{bibnamehash}{5fd24d3d1608a310ec205a6b201a5495}
#        \\strng{authorbibnamehash}{5fd24d3d1608a310ec205a6b201a5495}
#        \\strng{authornamehash}{5fd24d3d1608a310ec205a6b201a5495}
#        \\strng{authorfullhash}{5fd24d3d1608a310ec205a6b201a5495}
#        \\field{sortinit}{v}
# -      \\field{sortinithash}{02432525618c08e2b03cac47c19764af}
# +      \\field{sortinithash}{75dd7385c90b2252c3ae853a80ca853b}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'First Initial. prefix Last'
#   at t/names.t line 934.
# --- Got
# +++ Expected
# @@ -1,21 +1,21 @@
#  '    \\entry{L7}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=98edb0b90251df22b74328d9227eceb7}{%
#             family={Gloom},
#             familyi={G\\bibinitperiod},
#             given={Gregory\\bibnamedelima R.},
#             giveni={G\\bibinitperiod\\bibinitdelim R\\bibinitperiod},
#             prefix={van},
#             prefixi={v\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{98edb0b90251df22b74328d9227eceb7}
#        \\strng{fullhash}{98edb0b90251df22b74328d9227eceb7}
#        \\strng{bibnamehash}{98edb0b90251df22b74328d9227eceb7}
#        \\strng{authorbibnamehash}{98edb0b90251df22b74328d9227eceb7}
#        \\strng{authornamehash}{98edb0b90251df22b74328d9227eceb7}
#        \\strng{authorfullhash}{98edb0b90251df22b74328d9227eceb7}
#        \\field{sortinit}{v}
# -      \\field{sortinithash}{02432525618c08e2b03cac47c19764af}
# +      \\field{sortinithash}{75dd7385c90b2252c3ae853a80ca853b}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'First Initial prefix Last'
#   at t/names.t line 935.
# --- Got
# +++ Expected
# @@ -1,21 +1,21 @@
#  '    \\entry{L8}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=1211dc8dbbc191cbcab4da3c3c1fc48a}{%
#             family={Henkel},
#             familyi={H\\bibinitperiod},
#             given={Henry\\bibnamedelima F.},
#             giveni={H\\bibinitperiod\\bibinitdelim F\\bibinitperiod},
#             prefix={van},
#             prefixi={v\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{1211dc8dbbc191cbcab4da3c3c1fc48a}
#        \\strng{fullhash}{1211dc8dbbc191cbcab4da3c3c1fc48a}
#        \\strng{bibnamehash}{1211dc8dbbc191cbcab4da3c3c1fc48a}
#        \\strng{authorbibnamehash}{1211dc8dbbc191cbcab4da3c3c1fc48a}
#        \\strng{authornamehash}{1211dc8dbbc191cbcab4da3c3c1fc48a}
#        \\strng{authorfullhash}{1211dc8dbbc191cbcab4da3c3c1fc48a}
#        \\field{sortinit}{v}
# -      \\field{sortinithash}{02432525618c08e2b03cac47c19764af}
# +      \\field{sortinithash}{75dd7385c90b2252c3ae853a80ca853b}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'First {Last Last}'
#   at t/names.t line 936.
# --- Got
# +++ Expected
# @@ -1,19 +1,19 @@
#  '    \\entry{L9}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=bae61a889ab149a6deafe45333204cf0}{%
#             family={{Iliad Ipswich}},
#             familyi={I\\bibinitperiod},
#             given={Ian},
#             giveni={I\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{bae61a889ab149a6deafe45333204cf0}
#        \\strng{fullhash}{bae61a889ab149a6deafe45333204cf0}
#        \\strng{bibnamehash}{bae61a889ab149a6deafe45333204cf0}
#        \\strng{authorbibnamehash}{bae61a889ab149a6deafe45333204cf0}
#        \\strng{authornamehash}{bae61a889ab149a6deafe45333204cf0}
#        \\strng{authorfullhash}{bae61a889ab149a6deafe45333204cf0}
#        \\field{sortinit}{I}
# -      \\field{sortinithash}{9417e9a1288a9371e2691d999083ed39}
# +      \\field{sortinithash}{320bc8fe8101b9376f9f21cd507de0e8}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Last, Suffix, First'
#   at t/names.t line 937.
# --- Got
# +++ Expected
# @@ -1,21 +1,21 @@
#  '    \\entry{L10}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=37b4325752e394ddfb2fc810f6c88e27}{%
#             family={Jolly},
#             familyi={J\\bibinitperiod},
#             given={James},
#             giveni={J\\bibinitperiod},
#             suffix={III},
#             suffixi={I\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{37b4325752e394ddfb2fc810f6c88e27}
#        \\strng{fullhash}{37b4325752e394ddfb2fc810f6c88e27}
#        \\strng{bibnamehash}{37b4325752e394ddfb2fc810f6c88e27}
#        \\strng{authorbibnamehash}{37b4325752e394ddfb2fc810f6c88e27}
#        \\strng{authornamehash}{37b4325752e394ddfb2fc810f6c88e27}
#        \\strng{authorfullhash}{37b4325752e394ddfb2fc810f6c88e27}
#        \\field{sortinit}{J}
# -      \\field{sortinithash}{c45040a764d616897e7f5b30174d7b92}
# +      \\field{sortinithash}{fce5f8d0bd05e8d93f3dbe21c78897ca}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Last, Suffix, First Initial.'
#   at t/names.t line 938.
# --- Got
# +++ Expected
# @@ -1,21 +1,21 @@
#  '    \\entry{L10a}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=7bf2c9d8b89a1930ee91bfddcaf20c9c}{%
#             family={Pimentel},
#             familyi={P\\bibinitperiod},
#             given={Joseph\\bibnamedelima J.},
#             giveni={J\\bibinitperiod\\bibinitdelim J\\bibinitperiod},
#             suffix={Jr.},
#             suffixi={J\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{7bf2c9d8b89a1930ee91bfddcaf20c9c}
#        \\strng{fullhash}{7bf2c9d8b89a1930ee91bfddcaf20c9c}
#        \\strng{bibnamehash}{7bf2c9d8b89a1930ee91bfddcaf20c9c}
#        \\strng{authorbibnamehash}{7bf2c9d8b89a1930ee91bfddcaf20c9c}
#        \\strng{authornamehash}{7bf2c9d8b89a1930ee91bfddcaf20c9c}
#        \\strng{authorfullhash}{7bf2c9d8b89a1930ee91bfddcaf20c9c}
#        \\field{sortinit}{P}
# -      \\field{sortinithash}{bb5b15f2db90f7aef79bb9e83defefcb}
# +      \\field{sortinithash}{8d51b3d5b78d75b54308d706b9bbe285}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'prefix Last, Suffix, First'
#   at t/names.t line 939.
# --- Got
# +++ Expected
# @@ -1,23 +1,23 @@
#  '    \\entry{L11}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=9f48d231be68c9435fab4faca55a5caf}{%
#             family={Kluster},
#             familyi={K\\bibinitperiod},
#             given={Kevin},
#             giveni={K\\bibinitperiod},
#             prefix={van},
#             prefixi={v\\bibinitperiod},
#             suffix={Jr.},
#             suffixi={J\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{9f48d231be68c9435fab4faca55a5caf}
#        \\strng{fullhash}{9f48d231be68c9435fab4faca55a5caf}
#        \\strng{bibnamehash}{9f48d231be68c9435fab4faca55a5caf}
#        \\strng{authorbibnamehash}{9f48d231be68c9435fab4faca55a5caf}
#        \\strng{authornamehash}{9f48d231be68c9435fab4faca55a5caf}
#        \\strng{authorfullhash}{9f48d231be68c9435fab4faca55a5caf}
#        \\field{sortinit}{v}
# -      \\field{sortinithash}{02432525618c08e2b03cac47c19764af}
# +      \\field{sortinithash}{75dd7385c90b2252c3ae853a80ca853b}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Last Last Last, Initial. Initial.'
#   at t/names.t line 940.
# --- Got
# +++ Expected
# @@ -1,19 +1,19 @@
#  '    \\entry{L13}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=227ac48bb788a658cfaa4eefc71ff0cc}{%
#             family={Van\\bibnamedelimb de\\bibnamedelima Graaff},
#             familyi={V\\bibinitperiod\\bibinitdelim d\\bibinitperiod\\bibinitdelim G\\bibinitperiod},
#             given={R.\\bibnamedelimi J.},
#             giveni={R\\bibinitperiod\\bibinitdelim J\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{227ac48bb788a658cfaa4eefc71ff0cc}
#        \\strng{fullhash}{227ac48bb788a658cfaa4eefc71ff0cc}
#        \\strng{bibnamehash}{227ac48bb788a658cfaa4eefc71ff0cc}
#        \\strng{authorbibnamehash}{227ac48bb788a658cfaa4eefc71ff0cc}
#        \\strng{authornamehash}{227ac48bb788a658cfaa4eefc71ff0cc}
#        \\strng{authorfullhash}{227ac48bb788a658cfaa4eefc71ff0cc}
#        \\field{sortinit}{V}
# -      \\field{sortinithash}{02432525618c08e2b03cac47c19764af}
# +      \\field{sortinithash}{75dd7385c90b2252c3ae853a80ca853b}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Last Last-Last, First'
#   at t/names.t line 941.
# --- Got
# +++ Expected
# @@ -1,19 +1,19 @@
#  '    \\entry{L14}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=779475052c17ed56dc3be900d0dfdf87}{%
#             family={St\\bibnamedelima John-Mollusc},
#             familyi={S\\bibinitperiod\\bibinitdelim J\\bibinithyphendelim M\\bibinitperiod},
#             given={Oliver},
#             giveni={O\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{779475052c17ed56dc3be900d0dfdf87}
#        \\strng{fullhash}{779475052c17ed56dc3be900d0dfdf87}
#        \\strng{bibnamehash}{779475052c17ed56dc3be900d0dfdf87}
#        \\strng{authorbibnamehash}{779475052c17ed56dc3be900d0dfdf87}
#        \\strng{authornamehash}{779475052c17ed56dc3be900d0dfdf87}
#        \\strng{authorfullhash}{779475052c17ed56dc3be900d0dfdf87}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'First F.{\bibinitdelim }F. Last'
#   at t/names.t line 942.
# --- Got
# +++ Expected
# @@ -1,22 +1,22 @@
#  '    \\entry{L15}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=783c636e853e47a854ae034ebe9dde62}{%
#             family={Gompel},
#             familyi={G\\bibinitperiod},
#             given={Roger\\bibnamedelima P.{\\,}G.},
#             giveni={R\\bibinitperiod\\bibinitdelim P\\bibinitperiod},
#             prefix={van},
#             prefixi={v\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{783c636e853e47a854ae034ebe9dde62}
#        \\strng{fullhash}{783c636e853e47a854ae034ebe9dde62}
#        \\strng{bibnamehash}{783c636e853e47a854ae034ebe9dde62}
#        \\strng{authorbibnamehash}{783c636e853e47a854ae034ebe9dde62}
#        \\strng{authornamehash}{783c636e853e47a854ae034ebe9dde62}
#        \\strng{authorfullhash}{783c636e853e47a854ae034ebe9dde62}
#        \\field{extraname}{1}
#        \\field{sortinit}{v}
# -      \\field{sortinithash}{02432525618c08e2b03cac47c19764af}
# +      \\field{sortinithash}{75dd7385c90b2252c3ae853a80ca853b}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'First {F.\bibinitdelim F.} Last'
#   at t/names.t line 943.
# --- Got
# +++ Expected
# @@ -1,22 +1,22 @@
#  '    \\entry{L16}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=783c636e853e47a854ae034ebe9dde62}{%
#             family={Gompel},
#             familyi={G\\bibinitperiod},
#             given={Roger\\bibnamedelima {P.\\,G.}},
#             giveni={R\\bibinitperiod\\bibinitdelim P\\bibinitperiod},
#             prefix={van},
#             prefixi={v\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{783c636e853e47a854ae034ebe9dde62}
#        \\strng{fullhash}{783c636e853e47a854ae034ebe9dde62}
#        \\strng{bibnamehash}{783c636e853e47a854ae034ebe9dde62}
#        \\strng{authorbibnamehash}{783c636e853e47a854ae034ebe9dde62}
#        \\strng{authornamehash}{783c636e853e47a854ae034ebe9dde62}
#        \\strng{authorfullhash}{783c636e853e47a854ae034ebe9dde62}
#        \\field{extraname}{2}
#        \\field{sortinit}{v}
# -      \\field{sortinithash}{02432525618c08e2b03cac47c19764af}
# +      \\field{sortinithash}{75dd7385c90b2252c3ae853a80ca853b}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Last, First {F.\bibinitdelim F.}'
#   at t/names.t line 944.
# --- Got
# +++ Expected
# @@ -1,20 +1,20 @@
#  '    \\entry{L17}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=b51f667a3384d92ea5458ba80716bff7}{%
#             family={Lovecraft},
#             familyi={L\\bibinitperiod},
#             given={Bill\\bibnamedelima H.{\\,}P.},
#             giveni={B\\bibinitperiod\\bibinitdelim H\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{b51f667a3384d92ea5458ba80716bff7}
#        \\strng{fullhash}{b51f667a3384d92ea5458ba80716bff7}
#        \\strng{bibnamehash}{b51f667a3384d92ea5458ba80716bff7}
#        \\strng{authorbibnamehash}{b51f667a3384d92ea5458ba80716bff7}
#        \\strng{authornamehash}{b51f667a3384d92ea5458ba80716bff7}
#        \\strng{authorfullhash}{b51f667a3384d92ea5458ba80716bff7}
#        \\field{extraname}{1}
#        \\field{sortinit}{L}
# -      \\field{sortinithash}{dad3efd0836470093a7b4a7bb756eb8c}
# +      \\field{sortinithash}{2c7981aaabc885868aba60f0c09ee20f}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Last, First F.{\bibinitdelim }F.'
#   at t/names.t line 945.
# --- Got
# +++ Expected
# @@ -1,20 +1,20 @@
#  '    \\entry{L18}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=b51f667a3384d92ea5458ba80716bff7}{%
#             family={Lovecraft},
#             familyi={L\\bibinitperiod},
#             given={Bill\\bibnamedelima {H.\\,P.}},
#             giveni={B\\bibinitperiod\\bibinitdelim H\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{b51f667a3384d92ea5458ba80716bff7}
#        \\strng{fullhash}{b51f667a3384d92ea5458ba80716bff7}
#        \\strng{bibnamehash}{b51f667a3384d92ea5458ba80716bff7}
#        \\strng{authorbibnamehash}{b51f667a3384d92ea5458ba80716bff7}
#        \\strng{authornamehash}{b51f667a3384d92ea5458ba80716bff7}
#        \\strng{authorfullhash}{b51f667a3384d92ea5458ba80716bff7}
#        \\field{extraname}{2}
#        \\field{sortinit}{L}
# -      \\field{sortinithash}{dad3efd0836470093a7b4a7bb756eb8c}
# +      \\field{sortinithash}{2c7981aaabc885868aba60f0c09ee20f}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Firstname with hyphen'
#   at t/names.t line 946.
# --- Got
# +++ Expected
# @@ -1,19 +1,19 @@
#  '    \\entry{L19}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=83caa52f21f97e572dd3267bdf62978a}{%
#             family={Mustermann},
#             familyi={M\\bibinitperiod},
#             given={Klaus-Peter},
#             giveni={K\\bibinithyphendelim P\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{83caa52f21f97e572dd3267bdf62978a}
#        \\strng{fullhash}{83caa52f21f97e572dd3267bdf62978a}
#        \\strng{bibnamehash}{83caa52f21f97e572dd3267bdf62978a}
#        \\strng{authorbibnamehash}{83caa52f21f97e572dd3267bdf62978a}
#        \\strng{authornamehash}{83caa52f21f97e572dd3267bdf62978a}
#        \\strng{authorfullhash}{83caa52f21f97e572dd3267bdf62978a}
#        \\field{sortinit}{M}
# -      \\field{sortinithash}{2e5c2f51f7fa2d957f3206819bf86dc3}
# +      \\field{sortinithash}{cfd219b90152c06204fab207bc6c7cab}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Short given name with hyphen'
#   at t/names.t line 947.
# --- Got
# +++ Expected
# @@ -1,19 +1,19 @@
#  '    \\entry{L19a}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=0963f6904ccfeaac2770c5882a587001}{%
#             family={Lam},
#             familyi={L\\bibinitperiod},
#             given={Ho-Pun},
#             giveni={H\\bibinithyphendelim P\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{0963f6904ccfeaac2770c5882a587001}
#        \\strng{fullhash}{0963f6904ccfeaac2770c5882a587001}
#        \\strng{bibnamehash}{0963f6904ccfeaac2770c5882a587001}
#        \\strng{authorbibnamehash}{0963f6904ccfeaac2770c5882a587001}
#        \\strng{authornamehash}{0963f6904ccfeaac2770c5882a587001}
#        \\strng{authorfullhash}{0963f6904ccfeaac2770c5882a587001}
#        \\field{sortinit}{L}
# -      \\field{sortinithash}{dad3efd0836470093a7b4a7bb756eb8c}
# +      \\field{sortinithash}{2c7981aaabc885868aba60f0c09ee20f}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Protected dual given name'
#   at t/names.t line 948.
# --- Got
# +++ Expected
# @@ -1,19 +1,19 @@
#  '    \\entry{L20}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=5f26c2f3b33095d5b005714893f4d698}{%
#             family={Ford},
#             familyi={F\\bibinitperiod},
#             given={{John Henry}},
#             giveni={J\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{5f26c2f3b33095d5b005714893f4d698}
#        \\strng{fullhash}{5f26c2f3b33095d5b005714893f4d698}
#        \\strng{bibnamehash}{5f26c2f3b33095d5b005714893f4d698}
#        \\strng{authorbibnamehash}{5f26c2f3b33095d5b005714893f4d698}
#        \\strng{authornamehash}{5f26c2f3b33095d5b005714893f4d698}
#        \\strng{authorfullhash}{5f26c2f3b33095d5b005714893f4d698}
#        \\field{sortinit}{F}
# -      \\field{sortinithash}{fb0c0faa89eb6abae8213bf60e6799ea}
# +      \\field{sortinithash}{669c706c6f1fbf3b5a83d26f1d9e9e72}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'LaTeX encoded unicode family - 1'
#   at t/names.t line 949.
# --- Got
# +++ Expected
# @@ -1,20 +1,20 @@
#  '    \\entry{L22}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=e58b861545799d0eaf883402a882126e}{%
#             family={{Š}mith},
#             familyi={Š\\bibinitperiod},
#             given={Someone},
#             giveni={S\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{e58b861545799d0eaf883402a882126e}
#        \\strng{fullhash}{e58b861545799d0eaf883402a882126e}
#        \\strng{bibnamehash}{e58b861545799d0eaf883402a882126e}
#        \\strng{authorbibnamehash}{e58b861545799d0eaf883402a882126e}
#        \\strng{authornamehash}{e58b861545799d0eaf883402a882126e}
#        \\strng{authorfullhash}{e58b861545799d0eaf883402a882126e}
#        \\field{extraname}{1}
#        \\field{sortinit}{Š}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Unicode given name'
#   at t/names.t line 950.
# --- Got
# +++ Expected
# @@ -1 +1 @@
# -"    \\entry{L23}{book}{}\n      \\name{author}{1}{}{%\n        {{hash=4389a3c0dc7da74487b50808ba9436ad}{%\n           family={Smith},\n           familyi={S\\bibinitperiod},\n           given={\x{160}omeone},\n           giveni={\x{160}\\bibinitperiod}}}%\n      }\n      \\strng{namehash}{4389a3c0dc7da74487b50808ba9436ad}\n      \\strng{fullhash}{4389a3c0dc7da74487b50808ba9436ad}\n      \\strng{bibnamehash}{4389a3c0dc7da74487b50808ba9436ad}\n      \\strng{authorbibnamehash}{4389a3c0dc7da74487b50808ba9436ad}\n      \\strng{authornamehash}{4389a3c0dc7da74487b50808ba9436ad}\n      \\strng{authorfullhash}{4389a3c0dc7da74487b50808ba9436ad}\n      \\field{extraname}{3}\n      \\field{sortinit}{S}\n      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}\n      \\field{labelnamesource}{author}\n    \\endentry\n"
# +"    \\entry{L23}{book}{}\n      \\name{author}{1}{}{%\n        {{hash=4389a3c0dc7da74487b50808ba9436ad}{%\n           family={Smith},\n           familyi={S\\bibinitperiod},\n           given={\x{160}omeone},\n           giveni={\x{160}\\bibinitperiod}}}%\n      }\n      \\strng{namehash}{4389a3c0dc7da74487b50808ba9436ad}\n      \\strng{fullhash}{4389a3c0dc7da74487b50808ba9436ad}\n      \\strng{bibnamehash}{4389a3c0dc7da74487b50808ba9436ad}\n      \\strng{authorbibnamehash}{4389a3c0dc7da74487b50808ba9436ad}\n      \\strng{authornamehash}{4389a3c0dc7da74487b50808ba9436ad}\n      \\strng{authorfullhash}{4389a3c0dc7da74487b50808ba9436ad}\n      \\field{extraname}{3}\n      \\field{sortinit}{S}\n      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}\n      \\field{labelnamesource}{author}\n    \\endentry\n"

#   Failed test 'Unicode family name'
#   at t/names.t line 951.
# --- Got
# +++ Expected
# @@ -1 +1 @@
# -"    \\entry{L24}{book}{}\n      \\name{author}{1}{}{%\n        {{hash=e58b861545799d0eaf883402a882126e}{%\n           family={\x{160}mith},\n           familyi={\x{160}\\bibinitperiod},\n           given={Someone},\n           giveni={S\\bibinitperiod}}}%\n      }\n      \\strng{namehash}{e58b861545799d0eaf883402a882126e}\n      \\strng{fullhash}{e58b861545799d0eaf883402a882126e}\n      \\strng{bibnamehash}{e58b861545799d0eaf883402a882126e}\n      \\strng{authorbibnamehash}{e58b861545799d0eaf883402a882126e}\n      \\strng{authornamehash}{e58b861545799d0eaf883402a882126e}\n      \\strng{authorfullhash}{e58b861545799d0eaf883402a882126e}\n      \\field{extraname}{2}\n      \\field{sortinit}{\x{160}}\n      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}\n      \\field{labelnamesource}{author}\n    \\endentry\n"
# +"    \\entry{L24}{book}{}\n      \\name{author}{1}{}{%\n        {{hash=e58b861545799d0eaf883402a882126e}{%\n           family={\x{160}mith},\n           familyi={\x{160}\\bibinitperiod},\n           given={Someone},\n           giveni={S\\bibinitperiod}}}%\n      }\n      \\strng{namehash}{e58b861545799d0eaf883402a882126e}\n      \\strng{fullhash}{e58b861545799d0eaf883402a882126e}\n      \\strng{bibnamehash}{e58b861545799d0eaf883402a882126e}\n      \\strng{authorbibnamehash}{e58b861545799d0eaf883402a882126e}\n      \\strng{authornamehash}{e58b861545799d0eaf883402a882126e}\n      \\strng{authorfullhash}{e58b861545799d0eaf883402a882126e}\n      \\field{extraname}{2}\n      \\field{sortinit}{\x{160}}\n      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}\n      \\field{labelnamesource}{author}\n    \\endentry\n"

#   Failed test 'Single string name'
#   at t/names.t line 952.
# --- Got
# +++ Expected
# @@ -1,17 +1,17 @@
#  '    \\entry{L25}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=d7cd2c5ea0848abc3e90609558b84a45}{%
#             family={{American Psychological Association, Task Force on the Sexualization of Girls}},
#             familyi={A\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{d7cd2c5ea0848abc3e90609558b84a45}
#        \\strng{fullhash}{d7cd2c5ea0848abc3e90609558b84a45}
#        \\strng{bibnamehash}{d7cd2c5ea0848abc3e90609558b84a45}
#        \\strng{authorbibnamehash}{d7cd2c5ea0848abc3e90609558b84a45}
#        \\strng{authornamehash}{d7cd2c5ea0848abc3e90609558b84a45}
#        \\strng{authorfullhash}{d7cd2c5ea0848abc3e90609558b84a45}
#        \\field{sortinit}{A}
# -      \\field{sortinithash}{a3dcedd53b04d1adfd5ac303ecd5e6fa}
# +      \\field{sortinithash}{d77c7cdd82ff690d4c3ef13216f92f0b}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Hyphen at brace level <> 0'
#   at t/names.t line 953.
# --- Got
# +++ Expected
# @@ -1,17 +1,17 @@
#  '    \\entry{L26}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=8eee1dbafdbd0a4b73157e60f18b4784}{%
#             family={{Sci-Art Publishers}},
#             familyi={S\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{8eee1dbafdbd0a4b73157e60f18b4784}
#        \\strng{fullhash}{8eee1dbafdbd0a4b73157e60f18b4784}
#        \\strng{bibnamehash}{8eee1dbafdbd0a4b73157e60f18b4784}
#        \\strng{authorbibnamehash}{8eee1dbafdbd0a4b73157e60f18b4784}
#        \\strng{authornamehash}{8eee1dbafdbd0a4b73157e60f18b4784}
#        \\strng{authorfullhash}{8eee1dbafdbd0a4b73157e60f18b4784}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Bad name with consecutive commas'
#   at t/names.t line 955.
# --- Got
# +++ Expected
# @@ -1,6 +1,6 @@
#  '    \\entry{L28}{book}{}
#        \\field{sortinit}{0}
# -      \\field{sortinithash}{bcf7a1f4afb88b7299f988caccb80d1c}
# +      \\field{sortinithash}{168ad0c7c5ed09f1d28c6675717b5b03}
#        \\warn{\\item Name "Deux et al.,, O." is malformed (consecutive commas): skipping name}
#      \\endentry
#  '

#   Failed test 'Escaped name with 3 commas'
#   at t/names.t line 956.
# --- Got
# +++ Expected
# @@ -1,17 +1,17 @@
#  '    \\entry{L29}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=27ad192a3a715aa89152b2a4ee392e8c}{%
#             family={{U.S. Department of Health and Human Services, National Institute of Mental Health, National Heart, Lung and Blood Institute}},
#             familyi={U\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{27ad192a3a715aa89152b2a4ee392e8c}
#        \\strng{fullhash}{27ad192a3a715aa89152b2a4ee392e8c}
#        \\strng{bibnamehash}{27ad192a3a715aa89152b2a4ee392e8c}
#        \\strng{authorbibnamehash}{27ad192a3a715aa89152b2a4ee392e8c}
#        \\strng{authornamehash}{27ad192a3a715aa89152b2a4ee392e8c}
#        \\strng{authorfullhash}{27ad192a3a715aa89152b2a4ee392e8c}
#        \\field{sortinit}{U}
# -      \\field{sortinithash}{77a6935510e008adcf5b555e7b4f0711}
# +      \\field{sortinithash}{36a2444f5238e0dcf4bb59704df6624d}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'First First First First prefix prefix Last Last'
#   at t/names.t line 985.
# --- Got
# +++ Expected
# @@ -1,22 +1,22 @@
#  '    \\entry{L12}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=d7ca88c13a8f7ce1c23e920010a31f83}{%
#             family={Vall{é}e\\bibnamedelima Poussin},
#             familyi={V\\bibinitperiod\\bibinitdelim P\\bibinitperiod},
#             given={Charles\\bibnamedelimb Louis\\bibnamedelimb Xavier\\bibnamedelima Joseph},
#             giveni={C\\bibinitperiod\\bibinitdelim L\\bibinitperiod\\bibinitdelim X\\bibinitperiod\\bibinitdelim J\\bibinitperiod},
#             prefix={de\\bibnamedelima la},
#             prefixi={d\\bibinitperiod\\bibinitdelim l\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{d7ca88c13a8f7ce1c23e920010a31f83}
#        \\strng{fullhash}{d7ca88c13a8f7ce1c23e920010a31f83}
#        \\strng{bibnamehash}{d7ca88c13a8f7ce1c23e920010a31f83}
#        \\strng{authorbibnamehash}{d7ca88c13a8f7ce1c23e920010a31f83}
#        \\strng{authornamehash}{d7ca88c13a8f7ce1c23e920010a31f83}
#        \\strng{authorfullhash}{d7ca88c13a8f7ce1c23e920010a31f83}
#        \\field{sortinit}{d}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\true{uniqueprimaryauthor}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'LaTeX encoded unicode given name'
#   at t/names.t line 986.
# --- Got
# +++ Expected
# @@ -1,20 +1,20 @@
#  '    \\entry{L21}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=4389a3c0dc7da74487b50808ba9436ad}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={{\\v{S}}omeone},
#             giveni={\\v{S}\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{4389a3c0dc7da74487b50808ba9436ad}
#        \\strng{fullhash}{4389a3c0dc7da74487b50808ba9436ad}
#        \\strng{bibnamehash}{4389a3c0dc7da74487b50808ba9436ad}
#        \\strng{authorbibnamehash}{4389a3c0dc7da74487b50808ba9436ad}
#        \\strng{authornamehash}{4389a3c0dc7da74487b50808ba9436ad}
#        \\strng{authorfullhash}{4389a3c0dc7da74487b50808ba9436ad}
#        \\field{extraname}{1}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'LaTeX encoded unicode family name - 2'
#   at t/names.t line 987.
# --- Got
# +++ Expected
# @@ -1,21 +1,21 @@
#  '    \\entry{L22}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=e58b861545799d0eaf883402a882126e}{%
#             family={{\\v{S}}mith},
#             familyi={\\v{S}\\bibinitperiod},
#             given={Someone},
#             giveni={S\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{e58b861545799d0eaf883402a882126e}
#        \\strng{fullhash}{e58b861545799d0eaf883402a882126e}
#        \\strng{bibnamehash}{e58b861545799d0eaf883402a882126e}
#        \\strng{authorbibnamehash}{e58b861545799d0eaf883402a882126e}
#        \\strng{authornamehash}{e58b861545799d0eaf883402a882126e}
#        \\strng{authorfullhash}{e58b861545799d0eaf883402a882126e}
#        \\field{extraname}{1}
#        \\field{sortinit}{\\v{S}}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\true{uniqueprimaryauthor}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'LaTeX encoded unicode family name with tie char'
#   at t/names.t line 988.
# --- Got
# +++ Expected
# @@ -1,40 +1,40 @@
#  '    \\entry{L31}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=29c3ff92fff79d09a8b44d2f775de0b1}{%
#             family={{\\~{Z}}elly},
#             familyi={\\~{Z}\\bibinitperiod},
#             given={Arthur},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\name{editor}{1}{}{%
#          {{hash=29c3ff92fff79d09a8b44d2f775de0b1}{%
#             family={{\\~{Z}}elly},
#             familyi={\\~{Z}\\bibinitperiod},
#             given={Arthur},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\name{translator}{1}{}{%
#          {{hash=29c3ff92fff79d09a8b44d2f775de0b1}{%
#             family={{\\~{Z}}elly},
#             familyi={\\~{Z}\\bibinitperiod},
#             given={Arthur},
#             giveni={A\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{29c3ff92fff79d09a8b44d2f775de0b1}
#        \\strng{fullhash}{29c3ff92fff79d09a8b44d2f775de0b1}
#        \\strng{bibnamehash}{29c3ff92fff79d09a8b44d2f775de0b1}
#        \\strng{authorbibnamehash}{29c3ff92fff79d09a8b44d2f775de0b1}
#        \\strng{authornamehash}{29c3ff92fff79d09a8b44d2f775de0b1}
#        \\strng{authorfullhash}{29c3ff92fff79d09a8b44d2f775de0b1}
#        \\strng{editorbibnamehash}{29c3ff92fff79d09a8b44d2f775de0b1}
#        \\strng{editornamehash}{29c3ff92fff79d09a8b44d2f775de0b1}
#        \\strng{editorfullhash}{29c3ff92fff79d09a8b44d2f775de0b1}
#        \\strng{translatorbibnamehash}{29c3ff92fff79d09a8b44d2f775de0b1}
#        \\strng{translatornamehash}{29c3ff92fff79d09a8b44d2f775de0b1}
#        \\strng{translatorfullhash}{29c3ff92fff79d09a8b44d2f775de0b1}
#        \\field{sortinit}{\\~{Z}}
# -      \\field{sortinithash}{8f7b480688e809b50b6f6577b16f3db5}
# +      \\field{sortinithash}{156173bd08b075d7295bc3e0f4735a04}
#        \\true{uniqueprimaryauthor}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '
# Looks like you failed 32 tests of 74.
t/names.t .................
Dubious, test returned 32 (wstat 8192, 0x2000)
Failed 32/74 subtests
t/names_x.t ............... ok

#   Failed test 'Global labelyear setting - labelyear should be YEAR'
#   at t/options.t line 191.
# --- Got
# +++ Expected
# @@ -1,36 +1,36 @@
#  '    \\entry{L1}{book}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=bd051a2f7a5f377e3a62581b0e0f8577}{%
#             family={Doe},
#             familyi={D\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod},
#             givenun=0}}%
#        }
#        \\list{publisher}{1}{%
#          {Oxford}%
#        }
#        \\strng{namehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{fullhash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{bibnamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authorbibnamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authornamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authorfullhash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{day}{5}
#        \\field{month}{4}
#        \\field{origday}{30}
#        \\field{origmonth}{10}
#        \\field{origyear}{1985}
#        \\field{title}{Title 1}
#        \\field{year}{1998}
#        \\field{dateera}{ce}
#        \\field{origdateera}{ce}
#        \\keyw{one,two,three}
#      \\endentry
#  '

#   Failed test 'Entry-local biblatex option mappings - 1'
#   at t/options.t line 192.
# --- Got
# +++ Expected
# @@ -1,31 +1,31 @@
#  '    \\entry{L2}{book}{maxcitenames=3,maxbibnames=3,maxsortnames=3,maxitems=2}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=19eec87c959944d6d9c72434a42856ba}{%
#             family={Edwards},
#             familyi={E\\bibinitperiod},
#             given={Ellison},
#             giveni={E\\bibinitperiod},
#             givenun=0}}%
#        }
#        \\list{publisher}{1}{%
#          {Oxford}%
#        }
#        \\strng{namehash}{19eec87c959944d6d9c72434a42856ba}
#        \\strng{fullhash}{19eec87c959944d6d9c72434a42856ba}
#        \\strng{bibnamehash}{19eec87c959944d6d9c72434a42856ba}
#        \\strng{authorbibnamehash}{19eec87c959944d6d9c72434a42856ba}
#        \\strng{authornamehash}{19eec87c959944d6d9c72434a42856ba}
#        \\strng{authorfullhash}{19eec87c959944d6d9c72434a42856ba}
#        \\field{sortinit}{E}
# -      \\field{sortinithash}{c554bd1a0b76ea92b9f105fe36d9c7b0}
# +      \\field{sortinithash}{f615fb9c6fba11c6f962fb3fd599810e}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{day}{5}
#        \\field{month}{4}
#        \\field{title}{Title 2}
#        \\field{year}{1998}
#        \\field{dateera}{ce}
#      \\endentry
#  '

#   Failed test 'Entry-local biblatex option mappings - 2'
#   at t/options.t line 193.
# --- Got
# +++ Expected
# @@ -1,31 +1,31 @@
#  '    \\entry{L3}{book}{blah=10}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=490250da1f3b92580d97563dc96c6c84}{%
#             family={Bluntford},
#             familyi={B\\bibinitperiod},
#             given={Bunty},
#             giveni={B\\bibinitperiod},
#             givenun=0}}%
#        }
#        \\list{publisher}{1}{%
#          {Oxford}%
#        }
#        \\strng{namehash}{490250da1f3b92580d97563dc96c6c84}
#        \\strng{fullhash}{490250da1f3b92580d97563dc96c6c84}
#        \\strng{bibnamehash}{490250da1f3b92580d97563dc96c6c84}
#        \\strng{authorbibnamehash}{490250da1f3b92580d97563dc96c6c84}
#        \\strng{authornamehash}{490250da1f3b92580d97563dc96c6c84}
#        \\strng{authorfullhash}{490250da1f3b92580d97563dc96c6c84}
#        \\field{sortinit}{B}
# -      \\field{sortinithash}{8de16967003c7207dae369d874f1456e}
# +      \\field{sortinithash}{276475738cc058478c1677046f857703}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{day}{5}
#        \\field{month}{4}
#        \\field{title}{Title 3}
#        \\field{year}{1999}
#        \\field{dateera}{ce}
#      \\endentry
#  '
# Looks like you failed 3 tests of 9.
t/options.t ...............
Dubious, test returned 3 (wstat 768, 0x300)
Failed 3/9 subtests

#   Failed test 'Related entry test 1'
#   at t/related-entries.t line 282.
# --- Got
# +++ Expected
# @@ -1,32 +1,32 @@
#  '    \\entry{key1}{article}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=a517747c3d12f99244ae598910d979c5}{%
#             family={Author},
#             familyi={A\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{a517747c3d12f99244ae598910d979c5}
#        \\strng{fullhash}{a517747c3d12f99244ae598910d979c5}
#        \\strng{bibnamehash}{a517747c3d12f99244ae598910d979c5}
#        \\strng{authorbibnamehash}{a517747c3d12f99244ae598910d979c5}
#        \\strng{authornamehash}{a517747c3d12f99244ae598910d979c5}
#        \\strng{authorfullhash}{a517747c3d12f99244ae598910d979c5}
#        \\field{extraname}{1}
#        \\field{sortinit}{1}
# -      \\field{sortinithash}{50c6687d7fc80f50136d75228e3c59ba}
# +      \\field{sortinithash}{2174f786c6195e7fe2ee1c229b416e29}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{journaltitle}{Journal Title}
#        \\field{number}{5}
#        \\field{relatedtype}{reprintas}
#        \\field{shorthand}{RK1}
#        \\field{title}{Original Title}
#        \\field{volume}{12}
#        \\field{year}{1998}
#        \\field{dateera}{ce}
#        \\field{related}{78f825aaa0103319aaa1a30bf4fe3ada,3631578538a2d6ba5879b31a9a42f290}
#        \\field{pages}{125\\bibrangedash 150}
#        \\range{pages}{26}
#      \\endentry
#  '

#   Failed test 'Related entry test 2'
#   at t/related-entries.t line 283.
# --- Got
# +++ Expected
# @@ -1,37 +1,37 @@
#  '    \\entry{key2}{inbook}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=a517747c3d12f99244ae598910d979c5}{%
#             family={Author},
#             familyi={A\\bibinitperiod}}}%
#        }
#        \\list{location}{1}{%
#          {Location}%
#        }
#        \\list{publisher}{1}{%
#          {Publisher}%
#        }
#        \\strng{namehash}{a517747c3d12f99244ae598910d979c5}
#        \\strng{fullhash}{a517747c3d12f99244ae598910d979c5}
#        \\strng{bibnamehash}{a517747c3d12f99244ae598910d979c5}
#        \\strng{authorbibnamehash}{a517747c3d12f99244ae598910d979c5}
#        \\strng{authornamehash}{a517747c3d12f99244ae598910d979c5}
#        \\strng{authorfullhash}{a517747c3d12f99244ae598910d979c5}
#        \\field{extraname}{2}
#        \\field{sortinit}{2}
# -      \\field{sortinithash}{ed39bb39cf854d5250e95b1c1f94f4ed}
# +      \\field{sortinithash}{cbff857e587bcb4635511624d773949e}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{booktitle}{Booktitle}
#        \\field{relatedstring}{First}
#        \\field{relatedtype}{reprintof}
#        \\field{shorthand}{RK2}
#        \\field{title}{Reprint Title}
#        \\field{year}{2009}
#        \\field{dateera}{ce}
#        \\field{related}{c2add694bf942dc77b376592d9c862cd}
#        \\field{pages}{34\\bibrangedash 60}
#        \\range{pages}{27}
#      \\endentry
#  '

#   Failed test 'Related entry test 10'
#   at t/related-entries.t line 303.
# --- Got
# +++ Expected
# @@ -1,6 +1,6 @@
#  '    \\entry{c1}{book}{}
#        \\field{sortinit}{3}
# -      \\field{sortinithash}{a37a8ef248a93c322189792c34fc68c9}
# +      \\field{sortinithash}{a4b52e5432884761f50fb9571273b93e}
#        \\field{related}{9ab62b5ef34a985438bfdf7ee0102229}
#      \\endentry
#  '

#   Failed test 'Related uniquename - 1'
#   at t/related-entries.t line 382.
# --- Got
# +++ Expected
# @@ -1,33 +1,33 @@
#  '    \\entry{kullback}{book}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=34c5bbf9876c37127c3abe4e7d7a7198}{%
#             family={Kullback},
#             familyi={K\\bibinitperiod},
#             given={Solomon},
#             giveni={S\\bibinitperiod},
#             givenun=0}}%
#        }
#        \\list{location}{1}{%
#          {New York}%
#        }
#        \\list{publisher}{1}{%
#          {John Wiley \\& Sons}%
#        }
#        \\strng{namehash}{34c5bbf9876c37127c3abe4e7d7a7198}
#        \\strng{fullhash}{34c5bbf9876c37127c3abe4e7d7a7198}
#        \\strng{bibnamehash}{34c5bbf9876c37127c3abe4e7d7a7198}
#        \\strng{authorbibnamehash}{34c5bbf9876c37127c3abe4e7d7a7198}
#        \\strng{authornamehash}{34c5bbf9876c37127c3abe4e7d7a7198}
#        \\strng{authorfullhash}{34c5bbf9876c37127c3abe4e7d7a7198}
#        \\field{extraname}{1}
#        \\field{sortinit}{5}
# -      \\field{sortinithash}{5dd416adbafacc8226114bc0202d5fdd}
# +      \\field{sortinithash}{3c19c3776b658b3558e9e2e4840c01e2}
#        \\field{extradatescope}{year}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{langid}{english}
#        \\field{langidopts}{variant=american}
#        \\field{title}{Information Theory and Statistics}
#        \\field{year}{1959}
#      \\endentry
#  '

#   Failed test 'Related uniquename - 2'
#   at t/related-entries.t line 383.
# --- Got
# +++ Expected
# @@ -1,36 +1,36 @@
#  '    \\entry{kullback:related}{book}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=34c5bbf9876c37127c3abe4e7d7a7198}{%
#             family={Kullback},
#             familyi={K\\bibinitperiod},
#             given={Solomon},
#             giveni={S\\bibinitperiod},
#             givenun=0}}%
#        }
#        \\list{location}{1}{%
#          {New York}%
#        }
#        \\list{publisher}{1}{%
#          {Dover Publications}%
#        }
#        \\strng{namehash}{34c5bbf9876c37127c3abe4e7d7a7198}
#        \\strng{fullhash}{34c5bbf9876c37127c3abe4e7d7a7198}
#        \\strng{bibnamehash}{34c5bbf9876c37127c3abe4e7d7a7198}
#        \\strng{authorbibnamehash}{34c5bbf9876c37127c3abe4e7d7a7198}
#        \\strng{authornamehash}{34c5bbf9876c37127c3abe4e7d7a7198}
#        \\strng{authorfullhash}{34c5bbf9876c37127c3abe4e7d7a7198}
#        \\field{extraname}{2}
#        \\field{sortinit}{6}
# -      \\field{sortinithash}{7851c86048328b027313775d8fbd2131}
# +      \\field{sortinithash}{57e57fb8451e7fcfa45d1e069f6d3136}
#        \\field{extradatescope}{year}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{annotation}{A reprint of the \\texttt{kullback} entry. Note the format of the \\texttt{related} and \\texttt{relatedtype} fields}
#        \\field{langid}{english}
#        \\field{langidopts}{variant=american}
#        \\field{relatedtype}{origpubin}
#        \\field{title}{Information Theory and Statistics}
#        \\field{year}{1997}
#        \\field{related}{7963607e635f427aafeffbf28942c3bb}
#      \\endentry
#  '
# Looks like you failed 5 tests of 15.
t/related-entries.t .......
Dubious, test returned 5 (wstat 1280, 0x500)
Failed 5/15 subtests
t/remote-files.t .......... skipped: BIBER_DEV_TESTS not set
t/sections-complex.t ...... ok
t/sections.t .............. ok

#   Failed test 'Dynamic set test 1'
#   at t/set-dynamic.t line 170.
# --- Got
# +++ Expected
# @@ -1,6 +1,6 @@
#  '    \\entry{DynSet}{set}{}
#        \\set{Dynamic1,Dynamic2,Dynamic3}
#        \\field{sortinit}{1}
# -      \\field{sortinithash}{50c6687d7fc80f50136d75228e3c59ba}
# +      \\field{sortinithash}{2174f786c6195e7fe2ee1c229b416e29}
#      \\endentry
#  '

#   Failed test 'Dynamic set test 2'
#   at t/set-dynamic.t line 171.
# --- Got
# +++ Expected
# @@ -1,26 +1,26 @@
#  '    \\entry{Dynamic1}{book}{}
#        \\inset{DynSet}
#        \\name{author}{1}{}{%
#          {{hash=252caa7921a061ca92087a1a52f15b78}{%
#             family={Dynamism},
#             familyi={D\\bibinitperiod},
#             given={Derek},
#             giveni={D\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{252caa7921a061ca92087a1a52f15b78}
#        \\strng{fullhash}{252caa7921a061ca92087a1a52f15b78}
#        \\strng{bibnamehash}{252caa7921a061ca92087a1a52f15b78}
#        \\strng{authorbibnamehash}{252caa7921a061ca92087a1a52f15b78}
#        \\strng{authornamehash}{252caa7921a061ca92087a1a52f15b78}
#        \\strng{authorfullhash}{252caa7921a061ca92087a1a52f15b78}
#        \\field{sortinit}{8}
# -      \\field{sortinithash}{1b24cab5087933ef0826a7cd3b99e994}
# +      \\field{sortinithash}{07edf88d4ea82509b9c4b4d13f41c452}
#        \\field{labeldatesource}{year}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{annotation}{Some Dynamic Note}
#        \\field{shorthand}{d1}
#        \\field{title}{Doing Daring Deeds}
#        \\field{year}{2002}
#      \\endentry
#  '

#   Failed test 'Dynamic set test 3'
#   at t/set-dynamic.t line 172.
# --- Got
# +++ Expected
# @@ -1,25 +1,25 @@
#  '    \\entry{Dynamic2}{book}{}
#        \\inset{DynSet}
#        \\name{author}{1}{}{%
#          {{hash=894a5fe6de820f5dcce84a65581667f4}{%
#             family={Bunting},
#             familyi={B\\bibinitperiod},
#             given={Brian},
#             giveni={B\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{894a5fe6de820f5dcce84a65581667f4}
#        \\strng{fullhash}{894a5fe6de820f5dcce84a65581667f4}
#        \\strng{bibnamehash}{894a5fe6de820f5dcce84a65581667f4}
#        \\strng{authorbibnamehash}{894a5fe6de820f5dcce84a65581667f4}
#        \\strng{authornamehash}{894a5fe6de820f5dcce84a65581667f4}
#        \\strng{authorfullhash}{894a5fe6de820f5dcce84a65581667f4}
#        \\field{sortinit}{9}
# -      \\field{sortinithash}{54047ffb55bdefa0694bbd554c1b11a0}
# +      \\field{sortinithash}{1dd72ab054147731c9d824b49aba0534}
#        \\field{labeldatesource}{year}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{shorthand}{d2}
#        \\field{title}{Beautiful Birthdays}
#        \\field{year}{2010}
#      \\endentry
#  '

#   Failed test 'Dynamic set test 4'
#   at t/set-dynamic.t line 173.
# --- Got
# +++ Expected
# @@ -1,25 +1,25 @@
#  '    \\entry{Dynamic3}{book}{}
#        \\inset{DynSet}
#        \\name{author}{1}{}{%
#          {{hash=fc3cc97631ceaecdde2aee6cc60ab42b}{%
#             family={Regardless},
#             familyi={R\\bibinitperiod},
#             given={Roger},
#             giveni={R\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{fc3cc97631ceaecdde2aee6cc60ab42b}
#        \\strng{fullhash}{fc3cc97631ceaecdde2aee6cc60ab42b}
#        \\strng{bibnamehash}{fc3cc97631ceaecdde2aee6cc60ab42b}
#        \\strng{authorbibnamehash}{fc3cc97631ceaecdde2aee6cc60ab42b}
#        \\strng{authornamehash}{fc3cc97631ceaecdde2aee6cc60ab42b}
#        \\strng{authorfullhash}{fc3cc97631ceaecdde2aee6cc60ab42b}
#        \\field{sortinit}{1}
# -      \\field{sortinithash}{50c6687d7fc80f50136d75228e3c59ba}
# +      \\field{sortinithash}{2174f786c6195e7fe2ee1c229b416e29}
#        \\field{labeldatesource}{year}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{shorthand}{d3}
#        \\field{title}{Reckless Ravishings}
#        \\field{year}{2000}
#      \\endentry
#  '

#   Failed test 'Dynamic set test 5'
#   at t/set-dynamic.t line 174.
# --- Got
# +++ Expected
# @@ -1,24 +1,24 @@
#  '    \\entry{Dynamic3}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=fc3cc97631ceaecdde2aee6cc60ab42b}{%
#             family={Regardless},
#             familyi={R\\bibinitperiod},
#             given={Roger},
#             giveni={R\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{fc3cc97631ceaecdde2aee6cc60ab42b}
#        \\strng{fullhash}{fc3cc97631ceaecdde2aee6cc60ab42b}
#        \\strng{bibnamehash}{fc3cc97631ceaecdde2aee6cc60ab42b}
#        \\strng{authorbibnamehash}{fc3cc97631ceaecdde2aee6cc60ab42b}
#        \\strng{authornamehash}{fc3cc97631ceaecdde2aee6cc60ab42b}
#        \\strng{authorfullhash}{fc3cc97631ceaecdde2aee6cc60ab42b}
#        \\field{sortinit}{1}
# -      \\field{sortinithash}{50c6687d7fc80f50136d75228e3c59ba}
# +      \\field{sortinithash}{2174f786c6195e7fe2ee1c229b416e29}
#        \\field{labeldatesource}{year}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{shorthand}{d3}
#        \\field{title}{Reckless Ravishings}
#        \\field{year}{2000}
#      \\endentry
#  '

#   Failed test 'Dynamic set skipbiblist 1'
#   at t/set-dynamic.t line 176.
# --- Got
# +++ Expected
# @@ -1,26 +1,26 @@
#  '    \\entry{Dynamic1}{book}{}
#        \\inset{DynSet}
#        \\name{author}{1}{}{%
#          {{hash=252caa7921a061ca92087a1a52f15b78}{%
#             family={Dynamism},
#             familyi={D\\bibinitperiod},
#             given={Derek},
#             giveni={D\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{252caa7921a061ca92087a1a52f15b78}
#        \\strng{fullhash}{252caa7921a061ca92087a1a52f15b78}
#        \\strng{bibnamehash}{252caa7921a061ca92087a1a52f15b78}
#        \\strng{authorbibnamehash}{252caa7921a061ca92087a1a52f15b78}
#        \\strng{authornamehash}{252caa7921a061ca92087a1a52f15b78}
#        \\strng{authorfullhash}{252caa7921a061ca92087a1a52f15b78}
#        \\field{sortinit}{8}
# -      \\field{sortinithash}{1b24cab5087933ef0826a7cd3b99e994}
# +      \\field{sortinithash}{07edf88d4ea82509b9c4b4d13f41c452}
#        \\field{labeldatesource}{year}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{annotation}{Some Dynamic Note}
#        \\field{shorthand}{d1}
#        \\field{title}{Doing Daring Deeds}
#        \\field{year}{2002}
#      \\endentry
#  '
# Looks like you failed 6 tests of 7.
t/set-dynamic.t ...........
Dubious, test returned 6 (wstat 1536, 0x600)
Failed 6/7 subtests

#   Failed test 'Legacy set test 1'
#   at t/set-legacy.t line 120.
# --- Got
# +++ Expected
# @@ -1,6 +1,6 @@
#  '    \\entry{Elias1955}{set}{}
#        \\set{Elias1955a,Elias1955b}
#        \\field{sortinit}{1}
# -      \\field{sortinithash}{50c6687d7fc80f50136d75228e3c59ba}
# +      \\field{sortinithash}{2174f786c6195e7fe2ee1c229b416e29}
#      \\endentry
#  '
# Looks like you failed 1 test of 3.
t/set-legacy.t ............
Dubious, test returned 1 (wstat 256, 0x100)
Failed 1/3 subtests

#   Failed test 'Static set test 1'
#   at t/set-static.t line 159.
# --- Got
# +++ Expected
# @@ -1,7 +1,7 @@
#  '    \\entry{Static1}{set}{}
#        \\set{Static2,Static4,Static3}
#        \\field{sortinit}{B}
# -      \\field{sortinithash}{8de16967003c7207dae369d874f1456e}
# +      \\field{sortinithash}{276475738cc058478c1677046f857703}
#        \\field{annotation}{Some notes}
#      \\endentry
#  '

#   Failed test 'Static set test 2'
#   at t/set-static.t line 160.
# --- Got
# +++ Expected
# @@ -1,25 +1,25 @@
#  '    \\entry{Static2}{book}{}
#        \\inset{Static1}
#        \\name{author}{1}{}{%
#          {{hash=43874d80d7ce68027102819f16c47df1}{%
#             family={Bumble},
#             familyi={B\\bibinitperiod},
#             given={Brian},
#             giveni={B\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{43874d80d7ce68027102819f16c47df1}
#        \\strng{fullhash}{43874d80d7ce68027102819f16c47df1}
#        \\strng{bibnamehash}{43874d80d7ce68027102819f16c47df1}
#        \\strng{authorbibnamehash}{43874d80d7ce68027102819f16c47df1}
#        \\strng{authornamehash}{43874d80d7ce68027102819f16c47df1}
#        \\strng{authorfullhash}{43874d80d7ce68027102819f16c47df1}
#        \\field{sortinit}{B}
# -      \\field{sortinithash}{8de16967003c7207dae369d874f1456e}
# +      \\field{sortinithash}{276475738cc058478c1677046f857703}
#        \\field{labeldatesource}{year}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{annotation}{Some Blessed Note}
#        \\field{title}{Blessed Brains}
#        \\field{year}{2001}
#      \\endentry
#  '

#   Failed test 'Static set test 3'
#   at t/set-static.t line 161.
# --- Got
# +++ Expected
# @@ -1,24 +1,24 @@
#  '    \\entry{Static3}{book}{}
#        \\inset{Static1}
#        \\name{author}{1}{}{%
#          {{hash=22dafa5cd57bb5dd7f3e3bab98fd539c}{%
#             family={Dingle},
#             familyi={D\\bibinitperiod},
#             given={Derek},
#             giveni={D\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{22dafa5cd57bb5dd7f3e3bab98fd539c}
#        \\strng{fullhash}{22dafa5cd57bb5dd7f3e3bab98fd539c}
#        \\strng{bibnamehash}{22dafa5cd57bb5dd7f3e3bab98fd539c}
#        \\strng{authorbibnamehash}{22dafa5cd57bb5dd7f3e3bab98fd539c}
#        \\strng{authornamehash}{22dafa5cd57bb5dd7f3e3bab98fd539c}
#        \\strng{authorfullhash}{22dafa5cd57bb5dd7f3e3bab98fd539c}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\field{labeldatesource}{year}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{Castles and Crime}
#        \\field{year}{2002}
#      \\endentry
#  '

#   Failed test 'Static set test 4'
#   at t/set-static.t line 162.
# --- Got
# +++ Expected
# @@ -1,24 +1,24 @@
#  '    \\entry{Static4}{book}{}
#        \\inset{Static1}
#        \\name{author}{1}{}{%
#          {{hash=da80091c8cd89e5269bd55af1bd5d2fa}{%
#             family={Crenellation},
#             familyi={C\\bibinitperiod},
#             given={Clive},
#             giveni={C\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{da80091c8cd89e5269bd55af1bd5d2fa}
#        \\strng{fullhash}{da80091c8cd89e5269bd55af1bd5d2fa}
#        \\strng{bibnamehash}{da80091c8cd89e5269bd55af1bd5d2fa}
#        \\strng{authorbibnamehash}{da80091c8cd89e5269bd55af1bd5d2fa}
#        \\strng{authornamehash}{da80091c8cd89e5269bd55af1bd5d2fa}
#        \\strng{authorfullhash}{da80091c8cd89e5269bd55af1bd5d2fa}
#        \\field{sortinit}{C}
# -      \\field{sortinithash}{4c244ceae61406cdc0cc2ce1cb1ff703}
# +      \\field{sortinithash}{963e9d84a3da2344e8833203de5aed05}
#        \\field{labeldatesource}{year}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{Dungeons, Dark and Dangerous}
#        \\field{year}{2005}
#      \\endentry
#  '

#   Failed test 'Static set test 5'
#   at t/set-static.t line 163.
# --- Got
# +++ Expected
# @@ -1,24 +1,24 @@
#  '    \\entry{Static2}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=43874d80d7ce68027102819f16c47df1}{%
#             family={Bumble},
#             familyi={B\\bibinitperiod},
#             given={Brian},
#             giveni={B\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{43874d80d7ce68027102819f16c47df1}
#        \\strng{fullhash}{43874d80d7ce68027102819f16c47df1}
#        \\strng{bibnamehash}{43874d80d7ce68027102819f16c47df1}
#        \\strng{authorbibnamehash}{43874d80d7ce68027102819f16c47df1}
#        \\strng{authornamehash}{43874d80d7ce68027102819f16c47df1}
#        \\strng{authorfullhash}{43874d80d7ce68027102819f16c47df1}
#        \\field{sortinit}{1}
# -      \\field{sortinithash}{50c6687d7fc80f50136d75228e3c59ba}
# +      \\field{sortinithash}{2174f786c6195e7fe2ee1c229b416e29}
#        \\field{labeldatesource}{year}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{annotation}{Some Blessed Note}
#        \\field{title}{Blessed Brains}
#        \\field{year}{2001}
#      \\endentry
#  '
# Looks like you failed 5 tests of 5.
t/set-static.t ............
Dubious, test returned 5 (wstat 1280, 0x500)
Failed 5/5 subtests

#   Failed test 'dataonly - checking output'
#   at t/skips.t line 264.
# --- Got
# +++ Expected
# @@ -1,30 +1,30 @@
#  '    \\entry{skip4}{article}{dataonly}
#        \\name{author}{1}{}{%
#          {{hash=bd051a2f7a5f377e3a62581b0e0f8577}{%
#             family={Doe},
#             familyi={D\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod}}}%
#        }
#        \\list{location}{1}{%
#          {Cambridge}%
#        }
#        \\list{publisher}{1}{%
#          {A press}%
#        }
#        \\strng{namehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{fullhash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{bibnamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authorbibnamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authornamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authorfullhash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\field{labeldatesource}{year}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{shorthand}{AWS}
#        \\field{title}{Algorithms Which Sort}
#        \\field{year}{1932}
#      \\endentry
#  '

#   Failed test 'Set parent - with labels'
#   at t/skips.t line 266.
# --- Got
# +++ Expected
# @@ -1,8 +1,8 @@
#  '    \\entry{seta}{set}{}
#        \\set{set:membera,set:memberb,set:memberc}
#        \\field{labelalpha}{Doe10}
#        \\field{extraalpha}{1}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#      \\endentry
#  '

#   Failed test 'Set member - no labels 1'
#   at t/skips.t line 267.
# --- Got
# +++ Expected
# @@ -1,26 +1,26 @@
#  '    \\entry{set:membera}{book}{}
#        \\inset{seta}
#        \\name{author}{1}{}{%
#          {{hash=bd051a2f7a5f377e3a62581b0e0f8577}{%
#             family={Doe},
#             familyi={D\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{fullhash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{bibnamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authorbibnamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authornamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authorfullhash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{Set Member A}
#        \\field{year}{2010}
#        \\field{dateera}{ce}
#        \\keyw{key1,key2}
#      \\endentry
#  '

#   Failed test 'Set member - no labels 2'
#   at t/skips.t line 268.
# --- Got
# +++ Expected
# @@ -1,25 +1,25 @@
#  '    \\entry{set:memberb}{book}{}
#        \\inset{seta}
#        \\name{author}{1}{}{%
#          {{hash=bd051a2f7a5f377e3a62581b0e0f8577}{%
#             family={Doe},
#             familyi={D\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{fullhash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{bibnamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authorbibnamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authornamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authorfullhash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{Set Member B}
#        \\field{year}{2010}
#        \\field{dateera}{ce}
#      \\endentry
#  '

#   Failed test 'Set member - no labels 3'
#   at t/skips.t line 269.
# --- Got
# +++ Expected
# @@ -1,25 +1,25 @@
#  '    \\entry{set:memberc}{book}{}
#        \\inset{seta}
#        \\name{author}{1}{}{%
#          {{hash=bd051a2f7a5f377e3a62581b0e0f8577}{%
#             family={Doe},
#             familyi={D\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{fullhash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{bibnamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authorbibnamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authornamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authorfullhash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{Set Member C}
#        \\field{year}{2010}
#        \\field{dateera}{ce}
#      \\endentry
#  '

#   Failed test 'Not a set member - extradate continues from set 1'
#   at t/skips.t line 270.
# --- Got
# +++ Expected
# @@ -1,29 +1,29 @@
#  '    \\entry{noseta}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=bd051a2f7a5f377e3a62581b0e0f8577}{%
#             family={Doe},
#             familyi={D\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{fullhash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{bibnamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authorbibnamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authornamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authorfullhash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\field{extraname}{3}
#        \\field{labelalpha}{Doe10}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\field{extradate}{2}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{extraalpha}{2}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{Stand-Alone A}
#        \\field{year}{2010}
#        \\field{dateera}{ce}
#      \\endentry
#  '

#   Failed test 'Not a set member - extradate continues from set 2'
#   at t/skips.t line 271.
# --- Got
# +++ Expected
# @@ -1,29 +1,29 @@
#  '    \\entry{nosetb}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=bd051a2f7a5f377e3a62581b0e0f8577}{%
#             family={Doe},
#             familyi={D\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{fullhash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{bibnamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authorbibnamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authornamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authorfullhash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\field{extraname}{4}
#        \\field{labelalpha}{Doe10}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\field{extradate}{3}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{extraalpha}{3}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{Stand-Alone B}
#        \\field{year}{2010}
#        \\field{dateera}{ce}
#      \\endentry
#  '

#   Failed test 'Not a set member - extradate continues from set 3'
#   at t/skips.t line 272.
# --- Got
# +++ Expected
# @@ -1,29 +1,29 @@
#  '    \\entry{nosetc}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=bd051a2f7a5f377e3a62581b0e0f8577}{%
#             family={Doe},
#             familyi={D\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod}}}%
#        }
#        \\strng{namehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{fullhash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{bibnamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authorbibnamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authornamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authorfullhash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\field{extraname}{5}
#        \\field{labelalpha}{Doe10}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\field{extradate}{4}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{extraalpha}{4}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{Stand-Alone C}
#        \\field{year}{2010}
#        \\field{dateera}{ce}
#      \\endentry
#  '
# Looks like you failed 8 tests of 15.
t/skips.t .................
Dubious, test returned 8 (wstat 2048, 0x800)
Failed 8/15 subtests
t/sort-case.t ............. ok

#   Failed test '\alphaothers set by "and others"'
#   at t/sort-complex.t line 267.
# --- Got
# +++ Expected
# @@ -1,33 +1,33 @@
#  '    \\entry{L4}{book}{}
#        \\true{moreauthor}
#        \\true{morelabelname}
#        \\name{author}{1}{}{%
#          {{hash=bd051a2f7a5f377e3a62581b0e0f8577}{%
#             family={Doe},
#             familyi={D\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod}}}%
#        }
#        \\list{location}{1}{%
#          {Cambridge}%
#        }
#        \\list{publisher}{1}{%
#          {Another press}%
#        }
#        \\strng{namehash}{6eb389989020e8246fee90ac93fcecbe}
#        \\strng{fullhash}{6eb389989020e8246fee90ac93fcecbe}
#        \\strng{bibnamehash}{6eb389989020e8246fee90ac93fcecbe}
#        \\strng{authorbibnamehash}{6eb389989020e8246fee90ac93fcecbe}
#        \\strng{authornamehash}{6eb389989020e8246fee90ac93fcecbe}
#        \\strng{authorfullhash}{6eb389989020e8246fee90ac93fcecbe}
#        \\field{extraname}{2}
#        \\field{labelalpha}{Doe\\textbf{+}95}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\field{extraalpha}{2}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{Some title about sorting}
#        \\field{year}{1995}
#      \\endentry
#  '

#   Failed test 'bbl test 1'
#   at t/sort-complex.t line 268.
# --- Got
# +++ Expected
# @@ -1,31 +1,31 @@
#  '    \\entry{L1}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=bd051a2f7a5f377e3a62581b0e0f8577}{%
#             family={Doe},
#             familyi={D\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod}}}%
#        }
#        \\list{location}{1}{%
#          {Cambridge}%
#        }
#        \\list{publisher}{1}{%
#          {A press}%
#        }
#        \\strng{namehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{fullhash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{bibnamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authorbibnamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authornamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authorfullhash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\field{extraname}{1}
#        \\field{labelalpha}{Doe95}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\field{extraalpha}{1}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{Algorithms For Sorting}
#        \\field{year}{1995}
#      \\endentry
#  '

#   Failed test 'bbl test 2'
#   at t/sort-complex.t line 269.
# --- Got
# +++ Expected
# @@ -1,31 +1,31 @@
#  '    \\entry{L2}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=bd051a2f7a5f377e3a62581b0e0f8577}{%
#             family={Doe},
#             familyi={D\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod}}}%
#        }
#        \\list{location}{1}{%
#          {Cambridge}%
#        }
#        \\list{publisher}{1}{%
#          {A press}%
#        }
#        \\strng{namehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{fullhash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{bibnamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authorbibnamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authornamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authorfullhash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\field{extraname}{3}
#        \\field{labelalpha}{Doe95}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\field{extraalpha}{3}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{Sorting Algorithms}
#        \\field{year}{1995}
#      \\endentry
#  '

#   Failed test 'bbl test 3'
#   at t/sort-complex.t line 270.
# --- Got
# +++ Expected
# @@ -1,31 +1,31 @@
#  '    \\entry{L3}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=bd051a2f7a5f377e3a62581b0e0f8577}{%
#             family={Doe},
#             familyi={D\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod}}}%
#        }
#        \\list{location}{1}{%
#          {Cambridge}%
#        }
#        \\list{publisher}{1}{%
#          {A press}%
#        }
#        \\strng{namehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{fullhash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{bibnamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authorbibnamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authornamehash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\strng{authorfullhash}{bd051a2f7a5f377e3a62581b0e0f8577}
#        \\field{extraname}{2}
#        \\field{labelalpha}{Doe95}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\field{extraalpha}{2}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{More and More Algorithms}
#        \\field{year}{1995}
#      \\endentry
#  '

#   Failed test 'bbl test 4'
#   at t/sort-complex.t line 271.
# --- Got
# +++ Expected
# @@ -1,33 +1,33 @@
#  '    \\entry{L5}{book}{}
#        \\true{moreauthor}
#        \\true{morelabelname}
#        \\name{author}{1}{}{%
#          {{hash=bd051a2f7a5f377e3a62581b0e0f8577}{%
#             family={Doe},
#             familyi={D\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod}}}%
#        }
#        \\list{location}{1}{%
#          {Cambridge}%
#        }
#        \\list{publisher}{1}{%
#          {Another press}%
#        }
#        \\strng{namehash}{6eb389989020e8246fee90ac93fcecbe}
#        \\strng{fullhash}{6eb389989020e8246fee90ac93fcecbe}
#        \\strng{bibnamehash}{6eb389989020e8246fee90ac93fcecbe}
#        \\strng{authorbibnamehash}{6eb389989020e8246fee90ac93fcecbe}
#        \\strng{authornamehash}{6eb389989020e8246fee90ac93fcecbe}
#        \\strng{authorfullhash}{6eb389989020e8246fee90ac93fcecbe}
#        \\field{extraname}{1}
#        \\field{labelalpha}{Doe\\textbf{+}95}
#        \\field{sortinit}{D}
# -      \\field{sortinithash}{c438b3d5d027251ba63f5ed538d98af5}
# +      \\field{sortinithash}{2ef1bd9a78cc71eb74d7231c635177b8}
#        \\field{extraalpha}{1}
#        \\field{labelnamesource}{author}
#        \\field{labeltitlesource}{title}
#        \\field{title}{Some other title about sorting}
#        \\field{year}{1995}
#      \\endentry
#  '
# Looks like you failed 5 tests of 9.
t/sort-complex.t ..........
Dubious, test returned 5 (wstat 1280, 0x500)
Failed 5/9 subtests
t/sort-order.t ............ ok
t/sort-uc.t ............... ok
t/sorting.t ............... ok
t/tool-bltxml-inout.t ..... ok
t/tool-bltxml.t ........... ok
t/tool.t .................. ok
t/translit.t .............. ok

#   Failed test 'Uniquename namepart - 1'
#   at t/uniqueness-nameparts.t line 464.
# --- Got
# +++ Expected
# @@ -1,24 +1,24 @@
#  '    \\entry{un1}{article}{}
#        \\name{author}{1}{}{%
#          {{uniquename=1,uniquepart=middle,hash=329d8f9192ea3349d700160c9ddb505d}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod},
#             givenun=1,
#             middle={Simon},
#             middlei={S\\bibinitperiod},
#             middleun=1}}%
#        }
#        \\strng{namehash}{329d8f9192ea3349d700160c9ddb505d}
#        \\strng{fullhash}{329d8f9192ea3349d700160c9ddb505d}
#        \\strng{bibnamehash}{329d8f9192ea3349d700160c9ddb505d}
#        \\strng{authorbibnamehash}{329d8f9192ea3349d700160c9ddb505d}
#        \\strng{authornamehash}{329d8f9192ea3349d700160c9ddb505d}
#        \\strng{authorfullhash}{329d8f9192ea3349d700160c9ddb505d}
#        \\field{labelalpha}{SmiJohSim}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Uniquename namepart - 2'
#   at t/uniqueness-nameparts.t line 465.
# --- Got
# +++ Expected
# @@ -1,24 +1,24 @@
#  '    \\entry{un2}{article}{}
#        \\name{author}{1}{}{%
#          {{uniquename=2,uniquepart=middle,hash=7551114aede4ef69e4b3683039801706}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod},
#             givenun=1,
#             middle={Alan},
#             middlei={A\\bibinitperiod},
#             middleun=2}}%
#        }
#        \\strng{namehash}{7551114aede4ef69e4b3683039801706}
#        \\strng{fullhash}{7551114aede4ef69e4b3683039801706}
#        \\strng{bibnamehash}{7551114aede4ef69e4b3683039801706}
#        \\strng{authorbibnamehash}{7551114aede4ef69e4b3683039801706}
#        \\strng{authornamehash}{7551114aede4ef69e4b3683039801706}
#        \\strng{authorfullhash}{7551114aede4ef69e4b3683039801706}
#        \\field{labelalpha}{SmiJohAla}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Uniquename namepart - 3'
#   at t/uniqueness-nameparts.t line 466.
# --- Got
# +++ Expected
# @@ -1,24 +1,24 @@
#  '    \\entry{un3}{article}{}
#        \\name{author}{1}{}{%
#          {{uniquename=2,uniquepart=middle,hash=401aebda288799a7c757526242d8c9fc}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod},
#             givenun=1,
#             middle={Arthur},
#             middlei={A\\bibinitperiod},
#             middleun=2}}%
#        }
#        \\strng{namehash}{401aebda288799a7c757526242d8c9fc}
#        \\strng{fullhash}{401aebda288799a7c757526242d8c9fc}
#        \\strng{bibnamehash}{401aebda288799a7c757526242d8c9fc}
#        \\strng{authorbibnamehash}{401aebda288799a7c757526242d8c9fc}
#        \\strng{authornamehash}{401aebda288799a7c757526242d8c9fc}
#        \\strng{authorfullhash}{401aebda288799a7c757526242d8c9fc}
#        \\field{labelalpha}{SmiJohArt}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Uniquename namepart - 4'
#   at t/uniqueness-nameparts.t line 467.
# --- Got
# +++ Expected
# @@ -1,24 +1,24 @@
#  '    \\entry{un4}{article}{}
#        \\name{author}{1}{}{%
#          {{uniquename=1,uniquepart=given,hash=f6038a264619efefd49c7daac56424ca}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={Alan},
#             giveni={A\\bibinitperiod},
#             givenun=1,
#             middle={Simon},
#             middlei={S\\bibinitperiod},
#             middleun=0}}%
#        }
#        \\strng{namehash}{f6038a264619efefd49c7daac56424ca}
#        \\strng{fullhash}{f6038a264619efefd49c7daac56424ca}
#        \\strng{bibnamehash}{f6038a264619efefd49c7daac56424ca}
#        \\strng{authorbibnamehash}{f6038a264619efefd49c7daac56424ca}
#        \\strng{authornamehash}{f6038a264619efefd49c7daac56424ca}
#        \\strng{authorfullhash}{f6038a264619efefd49c7daac56424ca}
#        \\field{labelalpha}{SmiAlaSim}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Uniquename namepart - 5'
#   at t/uniqueness-nameparts.t line 469.
# --- Got
# +++ Expected
# @@ -1,24 +1,24 @@
#  '    \\entry{un1}{article}{}
#        \\name{author}{1}{}{%
#          {{uniquename=1,uniquepart=middle,hash=329d8f9192ea3349d700160c9ddb505d}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod},
#             givenun=2,
#             middle={Simon},
#             middlei={S\\bibinitperiod},
#             middleun=1}}%
#        }
#        \\strng{namehash}{329d8f9192ea3349d700160c9ddb505d}
#        \\strng{fullhash}{329d8f9192ea3349d700160c9ddb505d}
#        \\strng{bibnamehash}{329d8f9192ea3349d700160c9ddb505d}
#        \\strng{authorbibnamehash}{329d8f9192ea3349d700160c9ddb505d}
#        \\strng{authornamehash}{329d8f9192ea3349d700160c9ddb505d}
#        \\strng{authorfullhash}{329d8f9192ea3349d700160c9ddb505d}
#        \\field{labelalpha}{SmiJohSim}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Uniquename namepart - 6'
#   at t/uniqueness-nameparts.t line 470.
# --- Got
# +++ Expected
# @@ -1,24 +1,24 @@
#  '    \\entry{un2}{article}{}
#        \\name{author}{1}{}{%
#          {{uniquename=2,uniquepart=middle,hash=7551114aede4ef69e4b3683039801706}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod},
#             givenun=2,
#             middle={Alan},
#             middlei={A\\bibinitperiod},
#             middleun=2}}%
#        }
#        \\strng{namehash}{7551114aede4ef69e4b3683039801706}
#        \\strng{fullhash}{7551114aede4ef69e4b3683039801706}
#        \\strng{bibnamehash}{7551114aede4ef69e4b3683039801706}
#        \\strng{authorbibnamehash}{7551114aede4ef69e4b3683039801706}
#        \\strng{authornamehash}{7551114aede4ef69e4b3683039801706}
#        \\strng{authorfullhash}{7551114aede4ef69e4b3683039801706}
#        \\field{labelalpha}{SmiJohAla}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Uniquename namepart - 7'
#   at t/uniqueness-nameparts.t line 471.
# --- Got
# +++ Expected
# @@ -1,24 +1,24 @@
#  '    \\entry{un3}{article}{}
#        \\name{author}{1}{}{%
#          {{uniquename=2,uniquepart=middle,hash=401aebda288799a7c757526242d8c9fc}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod},
#             givenun=2,
#             middle={Arthur},
#             middlei={A\\bibinitperiod},
#             middleun=2}}%
#        }
#        \\strng{namehash}{401aebda288799a7c757526242d8c9fc}
#        \\strng{fullhash}{401aebda288799a7c757526242d8c9fc}
#        \\strng{bibnamehash}{401aebda288799a7c757526242d8c9fc}
#        \\strng{authorbibnamehash}{401aebda288799a7c757526242d8c9fc}
#        \\strng{authornamehash}{401aebda288799a7c757526242d8c9fc}
#        \\strng{authorfullhash}{401aebda288799a7c757526242d8c9fc}
#        \\field{labelalpha}{SmiJohArt}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Uniquename namepart - 8'
#   at t/uniqueness-nameparts.t line 472.
# --- Got
# +++ Expected
# @@ -1,24 +1,24 @@
#  '    \\entry{un4}{article}{}
#        \\name{author}{1}{}{%
#          {{uniquename=2,uniquepart=given,hash=f6038a264619efefd49c7daac56424ca}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={Alan},
#             giveni={A\\bibinitperiod},
#             givenun=2,
#             middle={Simon},
#             middlei={S\\bibinitperiod},
#             middleun=0}}%
#        }
#        \\strng{namehash}{f6038a264619efefd49c7daac56424ca}
#        \\strng{fullhash}{f6038a264619efefd49c7daac56424ca}
#        \\strng{bibnamehash}{f6038a264619efefd49c7daac56424ca}
#        \\strng{authorbibnamehash}{f6038a264619efefd49c7daac56424ca}
#        \\strng{authornamehash}{f6038a264619efefd49c7daac56424ca}
#        \\strng{authorfullhash}{f6038a264619efefd49c7daac56424ca}
#        \\field{labelalpha}{SmiAlaSim}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Uniquename namepart - 9'
#   at t/uniqueness-nameparts.t line 510.
# --- Got
# +++ Expected
# @@ -1,26 +1,26 @@
#  '    \\entry{un1}{article}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=329d8f9192ea3349d700160c9ddb505d}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod},
#             givenun=0,
#             middle={Simon},
#             middlei={S\\bibinitperiod},
#             middleun=0}}%
#        }
#        \\strng{namehash}{329d8f9192ea3349d700160c9ddb505d}
#        \\strng{fullhash}{329d8f9192ea3349d700160c9ddb505d}
#        \\strng{bibnamehash}{329d8f9192ea3349d700160c9ddb505d}
#        \\strng{authorbibnamehash}{329d8f9192ea3349d700160c9ddb505d}
#        \\strng{authornamehash}{329d8f9192ea3349d700160c9ddb505d}
#        \\strng{authorfullhash}{329d8f9192ea3349d700160c9ddb505d}
#        \\field{extraname}{5}
#        \\field{labelalpha}{SmiJohSim}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{extradate}{5}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Uniquename namepart - 10'
#   at t/uniqueness-nameparts.t line 511.
# --- Got
# +++ Expected
# @@ -1,24 +1,24 @@
#  '    \\entry{un2}{article}{}
#        \\name{author}{1}{}{%
#          {{uniquename=2,uniquepart=middle,hash=7551114aede4ef69e4b3683039801706}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod},
#             givenun=0,
#             middle={Alan},
#             middlei={A\\bibinitperiod},
#             middleun=2}}%
#        }
#        \\strng{namehash}{7551114aede4ef69e4b3683039801706}
#        \\strng{fullhash}{7551114aede4ef69e4b3683039801706}
#        \\strng{bibnamehash}{7551114aede4ef69e4b3683039801706}
#        \\strng{authorbibnamehash}{7551114aede4ef69e4b3683039801706}
#        \\strng{authornamehash}{7551114aede4ef69e4b3683039801706}
#        \\strng{authorfullhash}{7551114aede4ef69e4b3683039801706}
#        \\field{labelalpha}{SmiJohAla}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Uniquename namepart - 11'
#   at t/uniqueness-nameparts.t line 512.
# --- Got
# +++ Expected
# @@ -1,24 +1,24 @@
#  '    \\entry{un3}{article}{}
#        \\name{author}{1}{}{%
#          {{uniquename=2,uniquepart=middle,hash=401aebda288799a7c757526242d8c9fc}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={John},
#             giveni={J\\bibinitperiod},
#             givenun=0,
#             middle={Arthur},
#             middlei={A\\bibinitperiod},
#             middleun=2}}%
#        }
#        \\strng{namehash}{401aebda288799a7c757526242d8c9fc}
#        \\strng{fullhash}{401aebda288799a7c757526242d8c9fc}
#        \\strng{bibnamehash}{401aebda288799a7c757526242d8c9fc}
#        \\strng{authorbibnamehash}{401aebda288799a7c757526242d8c9fc}
#        \\strng{authornamehash}{401aebda288799a7c757526242d8c9fc}
#        \\strng{authorfullhash}{401aebda288799a7c757526242d8c9fc}
#        \\field{labelalpha}{SmiJohArt}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Uniquename namepart - 12'
#   at t/uniqueness-nameparts.t line 513.
# --- Got
# +++ Expected
# @@ -1,26 +1,26 @@
#  '    \\entry{un4}{article}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=f6038a264619efefd49c7daac56424ca}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={Alan},
#             giveni={A\\bibinitperiod},
#             givenun=0,
#             middle={Simon},
#             middlei={S\\bibinitperiod},
#             middleun=0}}%
#        }
#        \\strng{namehash}{f6038a264619efefd49c7daac56424ca}
#        \\strng{fullhash}{f6038a264619efefd49c7daac56424ca}
#        \\strng{bibnamehash}{f6038a264619efefd49c7daac56424ca}
#        \\strng{authorbibnamehash}{f6038a264619efefd49c7daac56424ca}
#        \\strng{authornamehash}{f6038a264619efefd49c7daac56424ca}
#        \\strng{authorfullhash}{f6038a264619efefd49c7daac56424ca}
#        \\field{extraname}{1}
#        \\field{labelalpha}{SmiAlaSim}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{extradate}{1}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Uniquename namepart - 13'
#   at t/uniqueness-nameparts.t line 516.
# --- Got
# +++ Expected
# @@ -1,26 +1,26 @@
#  '    \\entry{un5}{article}{uniquenametemplatename=test3}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,hash=74fba0d07ca65976bbff1034f9bb22e6}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={Arthur},
#             giveni={A\\bibinitperiod},
#             givenun=0,
#             middle={Simon},
#             middlei={S\\bibinitperiod},
#             middleun=0}}%
#        }
#        \\strng{namehash}{74fba0d07ca65976bbff1034f9bb22e6}
#        \\strng{fullhash}{74fba0d07ca65976bbff1034f9bb22e6}
#        \\strng{bibnamehash}{74fba0d07ca65976bbff1034f9bb22e6}
#        \\strng{authorbibnamehash}{74fba0d07ca65976bbff1034f9bb22e6}
#        \\strng{authornamehash}{74fba0d07ca65976bbff1034f9bb22e6}
#        \\strng{authorfullhash}{74fba0d07ca65976bbff1034f9bb22e6}
#        \\field{extraname}{2}
#        \\field{labelalpha}{SmiArtSim}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{extradate}{2}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Uniquename namepart - 14'
#   at t/uniqueness-nameparts.t line 517.
# --- Got
# +++ Expected
# @@ -1,26 +1,26 @@
#  '    \\entry{un6}{article}{}
#        \\name{author}{1}{uniquenametemplatename=test4}{%
#          {{uniquename=0,uniquepart=base,hash=8100e7d06d05938e91bf8863f5c20e33}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={Arthur},
#             giveni={A\\bibinitperiod},
#             givenun=0,
#             middle={Smythe},
#             middlei={S\\bibinitperiod},
#             middleun=0}}%
#        }
#        \\strng{namehash}{8100e7d06d05938e91bf8863f5c20e33}
#        \\strng{fullhash}{8100e7d06d05938e91bf8863f5c20e33}
#        \\strng{bibnamehash}{8100e7d06d05938e91bf8863f5c20e33}
#        \\strng{authorbibnamehash}{8100e7d06d05938e91bf8863f5c20e33}
#        \\strng{authornamehash}{8100e7d06d05938e91bf8863f5c20e33}
#        \\strng{authorfullhash}{8100e7d06d05938e91bf8863f5c20e33}
#        \\field{extraname}{3}
#        \\field{labelalpha}{SmiArtSmy}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{extradate}{3}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '

#   Failed test 'Uniquename namepart - 15'
#   at t/uniqueness-nameparts.t line 518.
# --- Got
# +++ Expected
# @@ -1,26 +1,26 @@
#  '    \\entry{un7}{article}{}
#        \\name{author}{1}{}{%
#          {{uniquename=0,uniquepart=base,uniquenametemplatename=test5,hash=c21736158273b6f2f368818459734e04}{%
#             family={Smith},
#             familyi={S\\bibinitperiod},
#             given={Arthur},
#             giveni={A\\bibinitperiod},
#             givenun=0,
#             middle={Smedley},
#             middlei={S\\bibinitperiod},
#             middleun=0}}%
#        }
#        \\strng{namehash}{c21736158273b6f2f368818459734e04}
#        \\strng{fullhash}{c21736158273b6f2f368818459734e04}
#        \\strng{bibnamehash}{c21736158273b6f2f368818459734e04}
#        \\strng{authorbibnamehash}{c21736158273b6f2f368818459734e04}
#        \\strng{authornamehash}{c21736158273b6f2f368818459734e04}
#        \\strng{authorfullhash}{c21736158273b6f2f368818459734e04}
#        \\field{extraname}{4}
#        \\field{labelalpha}{SmiArtSme}
#        \\field{sortinit}{S}
# -      \\field{sortinithash}{c319cff79d99c853d775f88277d4e45f}
# +      \\field{sortinithash}{322b1d5276f2f6c1bccdcd15920dbee6}
#        \\field{extradate}{4}
#        \\field{labelnamesource}{author}
#      \\endentry
#  '
# Looks like you failed 15 tests of 36.
t/uniqueness-nameparts.t ..
Dubious, test returned 15 (wstat 3840, 0xf00)
Failed 15/36 subtests
t/uniqueness.t ............ ok
t/utils.t ................. ok

#   Failed test 'xdata test - 1'
#   at t/xdata.t line 124.
# --- Got
# +++ Expected
# @@ -1,32 +1,32 @@
#  '    \\entry{xd1}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=51db4bfd331cba22959ce2d224c517cd}{%
#             family={Ellington},
#             familyi={E\\bibinitperiod},
#             given={Edward},
#             giveni={E\\bibinitperiod}}}%
#        }
#        \\list{location}{2}{%
#          {New York}%
#          {London}%
#        }
#        \\list{publisher}{1}{%
#          {Macmillan}%
#        }
#        \\strng{namehash}{51db4bfd331cba22959ce2d224c517cd}
#        \\strng{fullhash}{51db4bfd331cba22959ce2d224c517cd}
#        \\strng{bibnamehash}{51db4bfd331cba22959ce2d224c517cd}
#        \\strng{authorbibnamehash}{51db4bfd331cba22959ce2d224c517cd}
#        \\strng{authornamehash}{51db4bfd331cba22959ce2d224c517cd}
#        \\strng{authorfullhash}{51db4bfd331cba22959ce2d224c517cd}
#        \\field{extraname}{2}
#        \\field{sortinit}{E}
# -      \\field{sortinithash}{c554bd1a0b76ea92b9f105fe36d9c7b0}
# +      \\field{sortinithash}{f615fb9c6fba11c6f962fb3fd599810e}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{note}{A Note}
#        \\field{year}{2007}
#        \\field{dateera}{ce}
#      \\endentry
#  '

#   Failed test 'xdata test - 2'
#   at t/xdata.t line 125.
# --- Got
# +++ Expected
# @@ -1,34 +1,34 @@
#  '    \\entry{xd2}{book}{}
#        \\name{author}{1}{}{%
#          {{hash=68539e0ce4922cc4957c6cabf35e6fc8}{%
#             family={Pillington},
#             familyi={P\\bibinitperiod},
#             given={Peter},
#             giveni={P\\bibinitperiod}}}%
#        }
#        \\list{location}{2}{%
#          {New York}%
#          {London}%
#        }
#        \\list{publisher}{1}{%
#          {Routledge}%
#        }
#        \\strng{namehash}{68539e0ce4922cc4957c6cabf35e6fc8}
#        \\strng{fullhash}{68539e0ce4922cc4957c6cabf35e6fc8}
#        \\strng{bibnamehash}{68539e0ce4922cc4957c6cabf35e6fc8}
#        \\strng{authorbibnamehash}{68539e0ce4922cc4957c6cabf35e6fc8}
#        \\strng{authornamehash}{68539e0ce4922cc4957c6cabf35e6fc8}
#        \\strng{authorfullhash}{68539e0ce4922cc4957c6cabf35e6fc8}
#        \\field{sortinit}{P}
# -      \\field{sortinithash}{bb5b15f2db90f7aef79bb9e83defefcb}
# +      \\field{sortinithash}{8d51b3d5b78d75b54308d706b9bbe285}
#        \\field{extradatescope}{labelyear}
#        \\field{labeldatesource}{}
#        \\field{labelnamesource}{author}
#        \\field{abstract}{An abstract}
#        \\field{addendum}{Москва}
#        \\field{note}{A Note}
#        \\field{venue}{venue}
#        \\field{year}{2003}
#        \\field{dateera}{ce}
#      \\endentry
#  '
# Looks like you failed 2 tests of 5.
t/xdata.t .................
Dubious, test returned 2 (wstat 512, 0x200)
Failed 2/5 subtests

Test Summary Report
-------------------
t/annotations.t         (Wstat: 512 Tests: 2 Failed: 2)
  Failed tests:  1-2
  Non-zero exit status: 2
t/basic-misc.t          (Wstat: 3584 Tests: 69 Failed: 14)
  Failed tests:  1, 5, 10, 13, 16-18, 44, 59-62, 68-69
  Non-zero exit status: 14
t/biblatexml.t          (Wstat: 512 Tests: 5 Failed: 2)
  Failed tests:  1, 5
  Non-zero exit status: 2
t/crossrefs.t           (Wstat: 6144 Tests: 37 Failed: 24)
  Failed tests:  1-6, 8-16, 18-19, 21-22, 32-36
  Non-zero exit status: 24
t/datalists.t           (Wstat: 512 Tests: 15 Failed: 2)
  Failed tests:  13-14
  Non-zero exit status: 2
t/dateformats.t         (Wstat: 4352 Tests: 47 Failed: 17)
  Failed tests:  20-22, 24, 26, 28, 31, 33-42
  Non-zero exit status: 17
t/encoding.t            (Wstat: 2304 Tests: 10 Failed: 9)
  Failed tests:  1-8, 10
  Non-zero exit status: 9
t/names.t               (Wstat: 8192 Tests: 74 Failed: 32)
  Failed tests:  34-59, 61-62, 67-70
  Non-zero exit status: 32
t/options.t             (Wstat: 768 Tests: 9 Failed: 3)
  Failed tests:  7-9
  Non-zero exit status: 3
t/related-entries.t     (Wstat: 1280 Tests: 15 Failed: 5)
  Failed tests:  1-2, 10, 14-15
  Non-zero exit status: 5
t/set-dynamic.t         (Wstat: 1536 Tests: 7 Failed: 6)
  Failed tests:  2-7
  Non-zero exit status: 6
t/set-legacy.t          (Wstat: 256 Tests: 3 Failed: 1)
  Failed test:  1
  Non-zero exit status: 1
t/set-static.t          (Wstat: 1280 Tests: 5 Failed: 5)
  Failed tests:  1-5
  Non-zero exit status: 5
t/skips.t               (Wstat: 2048 Tests: 15 Failed: 8)
  Failed tests:  7, 9-15
  Non-zero exit status: 8
t/sort-complex.t        (Wstat: 1280 Tests: 9 Failed: 5)
  Failed tests:  2-6
  Non-zero exit status: 5
t/uniqueness-nameparts.t (Wstat: 3840 Tests: 36 Failed: 15)
  Failed tests:  1-8, 30-36
  Non-zero exit status: 15
t/xdata.t               (Wstat: 512 Tests: 5 Failed: 2)
  Failed tests:  1-2
  Non-zero exit status: 2
Files=46, Tests=1145, 79 wallclock secs ( 0.31 usr  0.08 sys + 48.25 cusr 30.08 csys = 78.72 CPU)
Result: FAIL
Failed 17/46 test programs. 152/1145 subtests failed.
builder for '/nix/store/aihi1s4nq230v3lvxsnqm0kin830i77m-perl5.30.0-biber-2.12.drv' failed with exit code 2
cannot build derivation '/nix/store/i0dh9vwwy191gmiph63lzpvv72jlh7ks-texlive-combined-full-2018.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bzcr505jpj3xpi22rhprzvjscqynys4p-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vgi8nlzwzx0apdghfb5wl1ka7dps615q-nixos-system-nixos-19.09pre191505.7d5375ebf4c.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vgi8nlzwzx0apdghfb5wl1ka7dps615q-nixos-system-nixos-19.09pre191505.7d5375ebf4c.drv' failed
```
