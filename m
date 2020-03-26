From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-cpuinfo: 4.0.0 -> 5.0.0
Date: Thu, 26 Mar 2020 12:14:46 +0000
Message-ID: <83420.c604396163@nixpkgs.nixlore.dev>
In-Reply-To: <83420@nixpkgs.nixlore.dev>
References: <83420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83420#issuecomment-604396163
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nixpkgs-review` and there are no new regressions (the 9 problematic packages already fail on Hydra):
```
4 package marked as broken and skipped:
python27Packages.breezy python27Packages.pytest-black python38Packages.graphql-server-core python38Packages.pytest-black

9 package failed to build:
google-music-scripts python37Packages.cirq python37Packages.datashader python37Packages.google-music python37Packages.google-music-proto python38Packages.cirq python38Packages.datashader python38Packages.google-music python38Packages.google-music-proto

28 package built:
python27Packages.bravado-core python27Packages.getmac python27Packages.py-cpuinfo python27Packages.pytest-benchmark python37Packages.audio-metadata python37Packages.bidict python37Packages.bravado-core python37Packages.entrance python37Packages.entrance-with-router-features python37Packages.getmac python37Packages.google-music-utils python37Packages.graphql-core python37Packages.graphql-server-core python37Packages.promise python37Packages.py-cpuinfo python37Packages.pytest-benchmark python37Packages.sanic python37Packages.sanic-auth python37Packages.sentry-sdk python38Packages.audio-metadata python38Packages.bidict python38Packages.bravado-core python38Packages.getmac python38Packages.google-music-utils python38Packages.graphql-core python38Packages.promise python38Packages.py-cpuinfo python38Packages.pytest-benchmark
```
nixpkgs-review log
<pre>
builder for '/nix/store/dqszbjkyypia6yghxvdc00snxf4k1ma9-python3.7-google-music-proto-2.5.1.drv' failed with exit code 1; last 10 log lines:
  adding 'google_music_proto-2.5.1.dist-info/top_level.txt'
  adding 'google_music_proto-2.5.1.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/google-music-proto-2.5.1/dist /build/google-music-proto-2.5.1
  Processing ./google_music_proto-2.5.1-py3-none-any.whl
  ERROR: Could not find a version that satisfies the requirement marshmallow<3.0,>=2.0 (from google-music-proto==2.5.1) (from versions: none)
  ERROR: No matching distribution found for marshmallow<3.0,>=2.0 (from google-music-proto==2.5.1)
cannot build derivation '/nix/store/g5iapwz6bqj5r3yrh48lkyir8nazcln5-python3.7-google-music-3.2.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3pvm3z884mvflv3c09n2lkb4bv0qv3y6-google-music-scripts-4.0.1.drv': 2 dependencies couldn't be built
builder for '/nix/store/mp2px8jxchsi9qajf37yr75bkk9lpn29-python3.8-google-music-proto-2.5.1.drv' failed with exit code 1; last 10 log lines:
  adding 'google_music_proto-2.5.1.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/google-music-proto-2.5.1/dist /build/google-music-proto-2.5.1
  Processing ./google_music_proto-2.5.1-py3-none-any.whl
  Requirement already satisfied: attrs<19.4,>=18.2 in /nix/store/797klcwyqhb1k24sbz4v9jcghl9sw43k-python3.8-attrs-19.3.0/lib/python3.8/site-packages (from google-music-proto==2.5.1) (19.3.0)
  ERROR: Could not find a version that satisfies the requirement marshmallow<3.0,>=2.0 (from google-music-proto==2.5.1) (from versions: none)
  ERROR: No matching distribution found for marshmallow<3.0,>=2.0 (from google-music-proto==2.5.1)
cannot build derivation '/nix/store/bzp5wysh4lazkqrfi2nvw2qx0xsgs992-python3.8-google-music-3.2.1.drv': 1 dependencies couldn't be built
builder for '/nix/store/x2r3j6433mzjg82y6lzx2jh5rm0i6kf7-python3.7-cirq-0.6.1.drv' failed with exit code 1; last 10 log lines:
  test_example_runs_superdense_coding                   73,461.6910 (80.99)     79,572.3570 (75.87)     74,231.6063 (79.92)     1,559.1434 (289.22)    73,792.4220 (79.67)       548.7850 (105.11)        1;1     13.4714 (0.01)         14           1
  test_example_runs_phase_estimator_perf                84,367.8860 (93.02)     90,556.8370 (86.34)     87,780.0082 (94.51)     2,002.8955 (371.53)    87,839.4230 (94.84)     3,484.6505 (667.40)        4;0     11.3921 (0.01)         12           1
  test_example_runs_hello_line_perf                    391,031.3600 (431.11)   461,431.6740 (439.95)   422,249.4362 (454.63)   27,868.5901 (>1000.0)  414,329.8020 (447.34)   42,112.4747 (>1000.0)       2;0      2.3683 (0.00)          5           1
  test_example_runs_bcs_mean_field_perf                395,670.3860 (436.22)   425,269.1380 (405.47)   408,981.7430 (440.35)   14,210.8227 (>1000.0)  404,308.6980 (436.52)   27,015.9148 (>1000.0)       1;0      2.4451 (0.00)          5           1
  -----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

  Legend:
    Outliers: 1 Standard Deviation from Mean; 1.5 IQR (InterQuartile Range) from 1st Quartile and 3rd Quartile.
    OPS: Operations Per Second, computed as 1 / Mean
  ===== 4 failed, 8327 passed, 69 xfailed, 221 warnings in 320.46s (0:05:20) =====
builder for '/nix/store/d1nymdwwqlwahas5y6ncr42dz96g72qd-python3.8-cirq-0.6.1.drv' failed with exit code 1; last 10 log lines:
  test_example_runs_superdense_coding                   71,728.0550 (77.34)     74,599.0760 (74.19)     73,098.2274 (76.99)       805.3354 (163.18)    73,208.4950 (77.17)     1,067.1620 (215.81)        5;0     13.6802 (0.01)         14           1
  test_example_runs_phase_estimator_perf                85,724.2760 (92.43)     87,579.5530 (87.10)     86,771.3093 (91.39)       572.3657 (115.97)    86,735.0645 (91.43)       892.6935 (180.52)        3;0     11.5245 (0.01)         12           1
  test_example_runs_bcs_mean_field_perf                327,785.3430 (353.44)   363,690.8010 (361.68)   348,000.3586 (366.54)   15,495.7663 (>1000.0)  352,330.2320 (371.38)   26,941.0643 (>1000.0)       2;0      2.8736 (0.00)          5           1
  test_example_runs_hello_line_perf                    328,911.0230 (354.65)   334,609.6220 (332.76)   331,614.9000 (349.28)    2,108.4026 (427.21)   331,392.8720 (349.31)    2,702.0610 (546.42)        2;0      3.0155 (0.00)          5           1
  -----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

  Legend:
    Outliers: 1 Standard Deviation from Mean; 1.5 IQR (InterQuartile Range) from 1st Quartile and 3rd Quartile.
    OPS: Operations Per Second, computed as 1 / Mean
  ===== 4 failed, 8327 passed, 69 xfailed, 221 warnings in 260.87s (0:04:20) =====
builder for '/nix/store/l13q36dms01h0y66v8wxyl9cfjyiq1if-python3.8-datashader-0.9.0.drv' failed with exit code 1; last 10 log lines:
  datashader/tests/test_xarray.py::test_count[source3]
  datashader/tests/test_xarray.py::test_count[source3]
  datashader/tests/test_xarray.py::test_count[source3]
  datashader/tests/test_xarray.py::test_count[source3]
  datashader/tests/test_xarray.py::test_count[source3]
    /build/datashader-0.9.0/datashader/core.py:1002: PendingDeprecationWarning: dropping variables using `drop` will be deprecated; using drop_vars is encouraged.
      source = source.drop([col for col in columns if col not in cols_to_keep])

  -- Docs: https://docs.pytest.org/en/latest/warnings.html
  ==== 11 failed, 530 passed, 13 skipped, 1041 warnings in 264.64s (0:04:24) =====
builder for '/nix/store/31p6jbbh63i9izg5k4y19djd58ssnj26-python3.7-datashader-0.9.0.drv' failed with exit code 1; last 10 log lines:
  datashader/tests/test_xarray.py::test_count[source3]
  datashader/tests/test_xarray.py::test_count[source3]
  datashader/tests/test_xarray.py::test_count[source3]
  datashader/tests/test_xarray.py::test_count[source3]
  datashader/tests/test_xarray.py::test_count[source3]
    /build/datashader-0.9.0/datashader/core.py:1002: PendingDeprecationWarning: dropping variables using `drop` will be deprecated; using drop_vars is encouraged.
      source = source.drop([col for col in columns if col not in cols_to_keep])

  -- Docs: https://docs.pytest.org/en/latest/warnings.html
  ===== 11 failed, 530 passed, 13 skipped, 57 warnings in 281.56s (0:04:41) ======
cannot build derivation '/nix/store/k3f1684m5p1d69gwgsc6iq5rdzisjvwl-env.drv': 9 dependencies couldn't be built
[28 built (6 failed), 575 copied (2322.7 MiB), 474.2 MiB DL]
error: build of '/nix/store/k3f1684m5p1d69gwgsc6iq5rdzisjvwl-env.drv' failed
</pre>
