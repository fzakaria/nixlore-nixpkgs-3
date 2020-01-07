From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Updates to awscli, botocore, boto3
Date: Tue, 07 Jan 2020 21:35:07 +0000
Message-ID: <77254.c571783691@nixpkgs.nixlore.dev>
In-Reply-To: <77254@nixpkgs.nixlore.dev>
References: <77254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77254#issuecomment-571783691
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, i was right, it breaks moto, which does break a lot:
```
ilder for '/nix/store/zrjw3pympfp5qgnjcji3ksjjhbh1bdcb-python3.7-moto-1.3.14.drv' failed with exit code 1; last 10 log lines:
  moto/xray/mock_client.py                                  39      3    92%
  moto/xray/models.py                                      146     18    88%
  moto/xray/responses.py                                    99     40    60%
  moto/xray/urls.py                                          4      0   100%
  --------------------------------------------------------------------------
  TOTAL                                                  35325   2996    92%
  ----------------------------------------------------------------------
  Ran 2663 tests in 678.139s

  FAILED (SKIP=4, errors=20)
cannot build derivation '/nix/store/2y0ci3db88slhh5vfc1j8yzkbqhp4y7n-python3.7-buildbot-2.5.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rkdhamyczx9s46iskhiz78bm5hjplm8j-python3.7-celery-4.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kgh1ra61s78zn7bq2yrgq3cxv85rbdb9-python3.7-pandas-0.25.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/shk8iq6kz59rncib0ylpngkyna3nkqa4-paperwork-1.2.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2sp4cn1rpazfa8s26ynkzvdc462sfwil-python3.7-CNVkit-0.9.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hznxaifna1a5yhp4l5akikhdddg222js-python3.7-acoustics-0.2.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z4lfg7xcnjfggv2izbw9r84n5828bdzl-python3.7-apache-airflow-1.10.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sxihwq5j46yw3z36wrr90knbmcamm1zz-python3.7-atomman-1.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0j5wrf1ki9lhzbv14g3sm606q416xq4l-python3.7-bkcharts-0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3zvng4ynv76vza8mw8xdwzmv6a2ginza-python3.7-csvs-to-sqlite-1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fqvnk0qm7aqf7vbi37g8hl06gnh5w604-python3.7-djmail-1.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gvi03c1b4l5aqcawg201g7vk0h2djn82-python3.7-drms-0.5.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b942lb8gdwalmypxkdlysvnl276nd6bl-python3.7-fastparquet-0.3.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/67qlq3p9bw1cssfi6v9h9847qk79ncb2-python3.7-flammkuchen-0.9.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y98l64qzyr4nv4jdmc7kqvs3cyxvgwr9-python3.7-geopandas-0.6.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pvkbicf2n5b054x8xi58cr3drk8vca1n-python3.7-google-cloud-monitoring-0.34.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/prqlrf6arnpgzvcljn3g77g190ikgi8h-python3.7-holoviews-1.12.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h35bghypardd7b9zmk3flcxs17cfmfml-python3.7-imbalanced-learn-0.6.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1inkdsvg42qqh9d1gpddfvm84d33nwis-python3.7-mesa-unstable-2019-12-09.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k68f7byjnjjs404sh1zbign9367l4xjl-python3.7-partd-1.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h3g430yx8vfc71jnz1j3djsiws2ygdar-python3.7-phik-0.9.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/51mvy5vxlfjmc7grvv0l8zapg4i6jsq9-python3.7-pvlib-0.7.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nxny1lm0hrc9fr7n5bas10pxshk6xw1p-python3.7-pyarrow-0.15.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lkycc3s4dxnpnym192qanmbk6460g2xh-python3.7-pybids-0.10.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3q6pfz13rbwakdpn8va2wz7gycp0nnjx-python3.7-pymatgen-2019.12.22.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mcspxn5cx4ah9j82s99ci4xc86lklj7g-python3.7-pymc3-3.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0snvfywi6jwpsrgfgvsqgizs46z6a7z2-python3.7-python3.7-buildbot-2.5.1-with-plugins.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ha8dawb09kdq0p2hgl4qv7i5ssj9fj2d-python3.7-python3.7-buildbot-2.5.1-with-plugins.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lzh2pv2jdmcz28rdhs1613y1vmi16whp-python3.7-pytrends-4.7.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/aqjbgki7ky4s5xqp1hiqd0jlmfi46abf-python3.7-quandl-3.4.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hm7j60bndwqb3j1y52myk3xhm3a4yf9z-python3.7-scikit-bio-0.5.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sya90ipm255spfi99if507fb3vjx88m9-python3.7-seaborn-0.9.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r2011ryhykfh4hb9a882kvd2s6fhkli7-python3.7-sentry-sdk-0.13.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mm2msfyggi9scgjpm6wmlk7wk2g83rjw-python3.7-srht-0.54.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3bzjxyxpsr1fwr4c1zqr28zxyh19q8s9-python3.7-statsmodels-0.10.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3mx1yj076lg97i8lnhxah1ydh3lmkrmv-python3.7-tablib-0.12.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0ai3y1vpyrnwpa27fb079j9sf1vazp3g-python3.7-trackpy-0.4.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/spin9qgnzk7cxig3g14l2pi3v47scc5r-python3.7-vega-2.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/iln4z7rfb11lqy8lqwx3lyfpfjf85r0g-python3.7-vega_datasets-0.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ibxlr7srknb8by7j6hmgj4ly1sshr1la-python3.7-vidstab-1.7.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ywxhh81ikm29nf39k7v8llj383a48y1c-python3.7-xarray-0.14.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h6rskr2kd3rb4aa2b988nn1m2saqa4rl-python3.7-xgboost-0.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wwlqb92x1arr9n8gqhzdazp4k2vjgky2-visidata-1.5.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h8gv9q8iwxbrxnqy3xplk943wsm4gwsb-python3.7-altair-4.0.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/z61k94skmvzx1s4yaazqr9li20k5hzs5-python3.7-awkward-0.12.18.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/cvm7pzj7rgvdnp5g1z96208mha5iibxk-python3.7-buildsrht-0.48.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jfgicfsihm4nxbyvwbm0h1waawhyl3n5-python3.7-cufflinks-0.16.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0ja7hy3fby7153ba6zzgaawf3v93mc1c-python3.7-dask-2.9.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/89xpkss5d4iwl66y9q0mnywlwz7wd75h-python3.7-google-cloud-bigquery-1.23.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/cqqvzv3qv84fswxnkxqj3xw9gm6h1rgj-python3.7-ibis-framework-1.2.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/b9pj7nlql266xhkfwq51fnwg22vq5cr3-python3.7-lammps-cython-0.5.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x2y1w8rq4fis6975kjjl32zxxwzivxa1-python3.7-listssrht-0.38.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dcslm86sx8h6b8y014x9z8ansia21mra-python3.7-mansrht-0.13.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9ywhgk6a6n14h5yn2kl5n963gkswz7h7-python3.7-metasrht-0.37.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1m1x3bs5v4n6kvv2cc63a0jm7fakiydw-python3.7-nbsmoke-0.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s8476lflwdxn211y5yam71kly5h657x1-python3.7-nipype-1.3.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xz9p9h5dbm6c25mfk2c3fzmycjn705lh-python3.7-osmnx-0.9.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1h6m2gg5qsy1h1pskk8y7z033yzjl3y7-python3.7-pastesrht-0.7.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yidz6p97bp566a09r4k4cbq6xdmib1a1-python3.7-pymatgen-lammps-0.4.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rva3q5lyz7y1g5d7nh73rx7ql0n059ry-python3.7-sumo-1.0.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3p0wzqdjg6ykv0s9wjli3nwd0vfv30mi-python3.7-todosrht-0.51.13.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b7zifs27llx6r1y8h7n6x3243dq3w7ch-python3.7-wrf-python-1.3.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pzq54p6vyzp5x2j5axpii2lh0n5frqn3-tebreak-1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hzi1yirpiwgw9c60m9rc179cixyla40w-python3.7-colorcet-2.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bzgfnqi38sihlnfkdixkfy4as53p946i-python3.7-dask-glm-0.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2b6rc2waxvl23z5k155w77bhlijfrf00-python3.7-dftfit-0.5.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/y3wjp5qf9rrf9f7x4xj7pvbcmq4rcsmf-python3.7-distributed-2.9.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pdgj9j0irz36hw07pix5s78h04shjzzj-python3.7-pyFFTW-0.11.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dqf801mwhl3g3pak655sppnbmin00ib5-python3.7-scikit-image-0.16.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7g33bhs1q109c5cr5wsi94p1cllwcq10-python3.7-scmsrht-0.16.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1k8hn7b7sjhdvpx58nl3n50fcdfdn1d4-python3.7-uproot-methods-0.7.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kcnq67wgj1bz0dhnmvp9pw0w7z4h1ix3-streamlit-0.50.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s5ming805ks0c82sarfx97kgclmw4bwg-caffe-1.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/slwf2p3jwz1bndfllvf2985cxqys6c1m-python3.7-PIMS-0.4.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hkb4g86ry0jwx6vjjhjw4mxcpvs1f0gq-python3.7-aplpy-2.0.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3qjn3wn9nr03ggky5qxx0mgcnffsi1mn-python3.7-dask-jobqueue-0.7.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1s4w0ys1pc6pb6lql4vzdp2wkjyl14r0-python3.7-dask-ml-1.1.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/kdsbpmkx52pjisjkkzn1na50fl54pkdn-python3.7-dask-mpi-2.0.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ngkkzgiq1nvjwrjaz1pk80iy6dc6bb6b-python3.7-dask-xgboost-0.1.9.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/w0x93hqi3q0bs7bjq4sp4wda1rj8sqb2-python3.7-datashader-0.9.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/sg2ykr3bq53awycm9x02azl2jkz4635r-python3.7-gitsrht-0.35.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1yqnz5z46xc29laclx3y3n977h1xlvlv-python3.7-glymur-0.8.18.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d4f41gi7k1fw7kcnq62y3b7vv9nvqy1r-python3.7-hvplot-0.5.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ci4snl0fwmlh2b4plm8sbzddhpkkvwkp-python3.7-image-match-1.1.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b9lgbjk8hll84a0rmji14b9rl09j5dzn-python3.7-imgaug-0.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hrsagnlmfr6gp0vpqfyl57hfvych0qxn-python3.7-runway-python-0.5.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xc46pdm9y81bwhpnanc4s5mhm6ysq7li-python3.7-slicedimage-4.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vzfn6jc1pasca2mn1vgyvmiwk3mh16fi-python3.7-streamz-0.5.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xwa7bxc0xazadyidgiil1ijbcpayi49f-python3.7-stumpy-1.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mq9s2d4bqc1wgbzsdqywzr2bm89ix7ln-python3.7-uproot-3.11.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/avqscpsi5ipzn08al2c9660n3ib6qp28-python3.7-dask-image-0.2.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/nrhlj4xdqmp9fg74ra4ilwg02gs1rrfg-python3.7-intake-0.5.4.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/kskvk1jdhn8yl19m4k31xj7gn9rmv9mw-python3.7-stytra-0.8.26.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/zsbrsp10nf8arj6hhmrpakwy059sxcnd-python3.7-sunpy-1.0.6.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/w8cmzmfqhcinn29wvmb41ggcxlrxccny-python3.8-hass-nabucasa-0.29.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/wazgds037fpmpix4cl3hm72r95hmnllk-python3.7-dispatchsrht-0.12.3.drv': 1 dependencies couldn't be built
```
