From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive-full fails to install
Date: Sat, 23 Aug 2014 14:07:57 +0000
Message-ID: <3734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3734
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env -i texlive-full` results in:

```
warning: there are multiple derivations named `texlive-full'; using the first one
installing `texlive-full'
these derivations will be built:
  /nix/store/1mc3bs705ph5nm1bwhjl4m48pvz28c36-TeXLive-linkdir.drv
building path(s) `/nix/store/4n3f6fz227k656w8331ygy9a8p29wi39-TeXLive-linkdir'
building /nix/store/4n3f6fz227k656w8331ygy9a8p29wi39-TeXLive-linkdir
/nix/store/085j31s6pfdwn6xl1g0x3i4pjcn2wvwf-gcc-wrapper-4.8.3
/nix/store/imrz6b17p18fmasy6146x2d9mf7z4q5c-perl-5.16.3
/nix/store/829a5dqgb7nijb8147iv8488gwq8m16k-texlive-extra-2014
/nix/store/wqccw6srw2h6ls0s1amkr57jaxm2l5bs-lmodern-2.004.4
/nix/store/jkhfvgl404mp80mdds33bn5brwb8y7hv-texlive-cm-super-2009
/nix/store/gy9j5j6qipz9lbl98my34ds9bw7lyvdj-texlive-core-2014
/nix/store/bhflc2kkrv6g79yb8kfn9phjz2w4ddab-texlive-pgf-2010
/nix/store/gaivn12ql5yp8kpf5ldsgv863xnz2z8m-texlive-latex-xcolor-2007
/nix/store/csf5pp5yni7gjddwd1yfmn5yf3xh58na-texlive-beamer-2013
/nix/store/36agjvxxy3a7zicnd5y60gv5hrsgkk1f-moderncv-1.5.1
/nix/store/pirzsmgd1rmrnlc2vxlc9z2bg8b08hyc-tipa-1.3
/nix/store/g3rhyivrs4n4vr96jzkzr05p3nqff0ya-tex4ht-1.0.2009_06_11_1038
/nix/store/fz2cvmaqyrnna6nn9p4lh2s6zsynww7k-texinfo-5.2
/nix/store/y9i6bky67b7k9rsc4wiqwbvvhx1llsj3-moderntimeline-0.7
Symlinking /nix/store/y9i6bky67b7k9rsc4wiqwbvvhx1llsj3-moderntimeline-0.7
find: `/nix/store/y9i6bky67b7k9rsc4wiqwbvvhx1llsj3-moderntimeline-0.7/share/info': No such file or directory
find: `/nix/store/y9i6bky67b7k9rsc4wiqwbvvhx1llsj3-moderntimeline-0.7/share/man': No such file or directory
find: `/nix/store/y9i6bky67b7k9rsc4wiqwbvvhx1llsj3-moderntimeline-0.7/share/info': No such file or directory
find: `/nix/store/y9i6bky67b7k9rsc4wiqwbvvhx1llsj3-moderntimeline-0.7/share/man': No such file or directory
.
cp: cannot stat '/nix/store/y9i6bky67b7k9rsc4wiqwbvvhx1llsj3-moderntimeline-0.7/libexec': No such file or directory
Symlinking /nix/store/fz2cvmaqyrnna6nn9p4lh2s6zsynww7k-texinfo-5.2
.
cp: cannot stat '/nix/store/fz2cvmaqyrnna6nn9p4lh2s6zsynww7k-texinfo-5.2/libexec': No such file or directory
Symlinking /nix/store/g3rhyivrs4n4vr96jzkzr05p3nqff0ya-tex4ht-1.0.2009_06_11_1038
find: `/nix/store/g3rhyivrs4n4vr96jzkzr05p3nqff0ya-tex4ht-1.0.2009_06_11_1038/share/info': No such file or directory
find: `/nix/store/g3rhyivrs4n4vr96jzkzr05p3nqff0ya-tex4ht-1.0.2009_06_11_1038/share/man': No such file or directory
find: `/nix/store/g3rhyivrs4n4vr96jzkzr05p3nqff0ya-tex4ht-1.0.2009_06_11_1038/share/info': No such file or directory
find: `/nix/store/g3rhyivrs4n4vr96jzkzr05p3nqff0ya-tex4ht-1.0.2009_06_11_1038/share/man': No such file or directory
....
cp: cannot stat '/nix/store/g3rhyivrs4n4vr96jzkzr05p3nqff0ya-tex4ht-1.0.2009_06_11_1038/libexec': No such file or directory
Symlinking /nix/store/pirzsmgd1rmrnlc2vxlc9z2bg8b08hyc-tipa-1.3
find: `/nix/store/pirzsmgd1rmrnlc2vxlc9z2bg8b08hyc-tipa-1.3/share/info': No such file or directory
find: `/nix/store/pirzsmgd1rmrnlc2vxlc9z2bg8b08hyc-tipa-1.3/share/man': No such file or directory
find: `/nix/store/pirzsmgd1rmrnlc2vxlc9z2bg8b08hyc-tipa-1.3/share/info': No such file or directory
find: `/nix/store/pirzsmgd1rmrnlc2vxlc9z2bg8b08hyc-tipa-1.3/share/man': No such file or directory
.
cp: cannot stat '/nix/store/pirzsmgd1rmrnlc2vxlc9z2bg8b08hyc-tipa-1.3/libexec': No such file or directory
Symlinking /nix/store/36agjvxxy3a7zicnd5y60gv5hrsgkk1f-moderncv-1.5.1
find: `/nix/store/36agjvxxy3a7zicnd5y60gv5hrsgkk1f-moderncv-1.5.1/share/info': No such file or directory
find: `/nix/store/36agjvxxy3a7zicnd5y60gv5hrsgkk1f-moderncv-1.5.1/share/man': No such file or directory
find: `/nix/store/36agjvxxy3a7zicnd5y60gv5hrsgkk1f-moderncv-1.5.1/share/info': No such file or directory
find: `/nix/store/36agjvxxy3a7zicnd5y60gv5hrsgkk1f-moderncv-1.5.1/share/man': No such file or directory
.
cp: cannot stat '/nix/store/36agjvxxy3a7zicnd5y60gv5hrsgkk1f-moderncv-1.5.1/libexec': No such file or directory
Symlinking /nix/store/csf5pp5yni7gjddwd1yfmn5yf3xh58na-texlive-beamer-2013
find: `/nix/store/csf5pp5yni7gjddwd1yfmn5yf3xh58na-texlive-beamer-2013/share/info': No such file or directory
find: `/nix/store/csf5pp5yni7gjddwd1yfmn5yf3xh58na-texlive-beamer-2013/share/man': No such file or directory
find: `/nix/store/csf5pp5yni7gjddwd1yfmn5yf3xh58na-texlive-beamer-2013/share/info': No such file or directory
find: `/nix/store/csf5pp5yni7gjddwd1yfmn5yf3xh58na-texlive-beamer-2013/share/man': No such file or directory
.
cp: cannot stat '/nix/store/csf5pp5yni7gjddwd1yfmn5yf3xh58na-texlive-beamer-2013/libexec': No such file or directory
Symlinking /nix/store/bhflc2kkrv6g79yb8kfn9phjz2w4ddab-texlive-pgf-2010
find: `/nix/store/bhflc2kkrv6g79yb8kfn9phjz2w4ddab-texlive-pgf-2010/share/info': No such file or directory
find: `/nix/store/bhflc2kkrv6g79yb8kfn9phjz2w4ddab-texlive-pgf-2010/share/man': No such file or directory
find: `/nix/store/bhflc2kkrv6g79yb8kfn9phjz2w4ddab-texlive-pgf-2010/share/info': No such file or directory
find: `/nix/store/bhflc2kkrv6g79yb8kfn9phjz2w4ddab-texlive-pgf-2010/share/man': No such file or directory
.
cp: cannot stat '/nix/store/bhflc2kkrv6g79yb8kfn9phjz2w4ddab-texlive-pgf-2010/libexec': No such file or directory
Symlinking /nix/store/gaivn12ql5yp8kpf5ldsgv863xnz2z8m-texlive-latex-xcolor-2007
find: `/nix/store/gaivn12ql5yp8kpf5ldsgv863xnz2z8m-texlive-latex-xcolor-2007/share/info': No such file or directory
find: `/nix/store/gaivn12ql5yp8kpf5ldsgv863xnz2z8m-texlive-latex-xcolor-2007/share/man': No such file or directory
find: `/nix/store/gaivn12ql5yp8kpf5ldsgv863xnz2z8m-texlive-latex-xcolor-2007/share/info': No such file or directory
find: `/nix/store/gaivn12ql5yp8kpf5ldsgv863xnz2z8m-texlive-latex-xcolor-2007/share/man': No such file or directory
.
cp: cannot stat '/nix/store/gaivn12ql5yp8kpf5ldsgv863xnz2z8m-texlive-latex-xcolor-2007/libexec': No such file or directory
Symlinking /nix/store/jkhfvgl404mp80mdds33bn5brwb8y7hv-texlive-cm-super-2009
find: `/nix/store/jkhfvgl404mp80mdds33bn5brwb8y7hv-texlive-cm-super-2009/share/info': No such file or directory
find: `/nix/store/jkhfvgl404mp80mdds33bn5brwb8y7hv-texlive-cm-super-2009/share/man': No such file or directory
find: `/nix/store/jkhfvgl404mp80mdds33bn5brwb8y7hv-texlive-cm-super-2009/share/info': No such file or directory
find: `/nix/store/jkhfvgl404mp80mdds33bn5brwb8y7hv-texlive-cm-super-2009/share/man': No such file or directory
.
cp: cannot stat '/nix/store/jkhfvgl404mp80mdds33bn5brwb8y7hv-texlive-cm-super-2009/libexec': No such file or directory
Symlinking /nix/store/wqccw6srw2h6ls0s1amkr57jaxm2l5bs-lmodern-2.004.4
find: `/nix/store/wqccw6srw2h6ls0s1amkr57jaxm2l5bs-lmodern-2.004.4/share/info': No such file or directory
find: `/nix/store/wqccw6srw2h6ls0s1amkr57jaxm2l5bs-lmodern-2.004.4/share/man': No such file or directory
find: `/nix/store/wqccw6srw2h6ls0s1amkr57jaxm2l5bs-lmodern-2.004.4/share/info': No such file or directory
find: `/nix/store/wqccw6srw2h6ls0s1amkr57jaxm2l5bs-lmodern-2.004.4/share/man': No such file or directory
..
cp: cannot stat '/nix/store/wqccw6srw2h6ls0s1amkr57jaxm2l5bs-lmodern-2.004.4/libexec': No such file or directory
Symlinking /nix/store/829a5dqgb7nijb8147iv8488gwq8m16k-texlive-extra-2014
find: `/nix/store/829a5dqgb7nijb8147iv8488gwq8m16k-texlive-extra-2014/share/info': No such file or directory
find: `/nix/store/829a5dqgb7nijb8147iv8488gwq8m16k-texlive-extra-2014/share/man': No such file or directory
find: `/nix/store/829a5dqgb7nijb8147iv8488gwq8m16k-texlive-extra-2014/share/info': No such file or directory
find: `/nix/store/829a5dqgb7nijb8147iv8488gwq8m16k-texlive-extra-2014/share/man': No such file or directory
.............^Cerror: interrupted by the user
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3734
