From: "adisbladis" <adis@blad.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages: Add version and pname attributes to packages
Date: Fri, 03 Nov 2017 07:18:08 +0000
Message-ID: <31176.patch.f3281e4c803d@nixpkgs.nixlore.dev>
In-Reply-To: <31176@nixpkgs.nixlore.dev>
References: <31176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31176/commits/f3281e4c803d20e450abaf495c0af5ab0d2b5700
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/office/paperwork/backend.nix |    2 +-
 .../development/compilers/jsonnet/default.nix |    1 +
 pkgs/development/libraries/boost/generic.nix  |    2 +-
 pkgs/development/libraries/kmsxx/default.nix  |    4 +-
 .../development/libraries/libxslt/default.nix |    4 +-
 .../python-modules/arelle/default.nix         |    3 +-
 .../python-modules/asn1ate/default.nix        |    3 +-
 .../python-modules/augeas/default.nix         |    3 +-
 .../python-modules/blockdiag/default.nix      |    3 +-
 .../python-modules/bottleneck/default.nix     |    5 +-
 .../python-modules/cgroup-utils/default.nix   |    3 +-
 .../python-modules/construct/default.nix      |    3 +-
 .../python-modules/cymem/default.nix          |    9 +-
 .../python-modules/django-hijack/default.nix  |    5 +-
 .../python-modules/dkimpy/default.nix         |    3 +-
 .../python-modules/fastimport/default.nix     |    3 +-
 .../python-modules/first/default.nix          |    7 +-
 .../python-modules/geopandas/default.nix      |    3 +-
 .../python-modules/gevent/default.nix         |    4 +-
 .../python-modules/gflags/default.nix         |    3 +-
 .../python-modules/graph-tool/2.x.x.nix       |    3 +-
 .../python-modules/hmmlearn/default.nix       |    3 +-
 .../python-modules/hyperlink/default.nix      |    4 +-
 .../python-modules/keystoneclient/default.nix |    3 +-
 .../python-modules/keyutils/default.nix       |    3 +-
 .../python-modules/libgpuarray/default.nix    |   21 +-
 .../python-modules/llfuse/default.nix         |    4 +-
 .../python-modules/murmurhash/default.nix     |   11 +-
 .../python-modules/nilearn/default.nix        |    2 +-
 .../python-modules/nwdiag/default.nix         |    4 +-
 .../python-modules/path.py/default.nix        |    4 +-
 .../python-modules/pip-tools/default.nix      |    2 +-
 .../python-modules/powerline/default.nix      |    8 +-
 .../python-modules/protobuf/default.nix       |    2 +-
 .../python-modules/pwntools/default.nix       |    2 +-
 .../python-modules/pyGithub/default.nix       |    3 +-
 .../python-modules/pybfd/default.nix          |    4 +-
 .../python-modules/pycangjie/default.nix      |    3 +-
 .../python-modules/pychromecast/default.nix   |    3 +-
 .../python-modules/pycrypto/default.nix       |    3 +-
 .../python-modules/pycuda/compyte.nix         |    9 +-
 .../python-modules/pyev/default.nix           |    4 +-
 .../python-modules/pyftgl/default.nix         |    8 +-
 .../development/python-modules/pygame/git.nix |    3 +-
 .../python-modules/pygobject/3.nix            |    4 +-
 .../python-modules/pygobject/default.nix      |    3 +-
 .../python-modules/pygtk/default.nix          |    4 +-
 .../pygtksourceview/default.nix               |    8 +-
 .../python-modules/pyocr/default.nix          |    3 +-
 pkgs/development/python-modules/pyqt/4.x.nix  |    6 +-
 pkgs/development/python-modules/pyqt/5.x.nix  |    6 +-
 .../python-modules/pyro/default.nix           |    5 +-
 .../python-modules/pysc2/default.nix          |    3 +-
 .../python-modules/pyslurm/default.nix        |    4 +-
 .../python-modules/pysoundfile/default.nix    |    4 +-
 .../python-modules/pytest-expect/default.nix  |    5 +-
 .../development/python-modules/pytest/2_7.nix |    4 +-
 .../development/python-modules/pytest/2_8.nix |    4 +-
 .../development/python-modules/pytest/2_9.nix |    4 +-
 .../python-modules/python-fuse/default.nix    |    4 +-
 .../python-modules/python-utils/default.nix   |    3 +-
 .../python-modules/python_fedora/default.nix  |    2 +-
 .../python-modules/pywbem/default.nix         |    3 +-
 .../rackspace-novaclient/default.nix          |   33 +-
 .../python-modules/raven/default.nix          |    4 +-
 .../recursive-pth-loader/default.nix          |    4 +-
 .../python-modules/robomachine/default.nix    |    4 +-
 .../robotframework-ride/default.nix           |    3 +-
 .../python-modules/robotframework/default.nix |    3 +-
 .../python-modules/scapy/default.nix          |    4 +-
 .../python-modules/selenium/default.nix       |    7 +-
 .../python-modules/seqdiag/default.nix        |    4 +-
 .../python-modules/spacy/default.nix          |   15 +-
 .../python-modules/sphfile/default.nix        |    3 +-
 .../python-modules/spotipy/default.nix        |    2 +-
 .../python-modules/sybase/default.nix         |    3 +-
 .../python-modules/systemd/default.nix        |    3 +-
 .../python-modules/tensorflow/default.nix     |    2 +
 .../python-modules/thinc/default.nix          |   11 +-
 .../u-msgpack-python/default.nix              |    3 +-
 .../python-modules/umemcache/default.nix      |    3 +-
 .../python-modules/uritools/default.nix       |    2 +-
 .../python-modules/usbtmc/default.nix         |    3 +-
 .../waitress-django/default.nix               |    8 +-
 .../python-modules/webencodings/default.nix   |    5 +-
 .../python-modules/wxPython/3.0.nix           |    3 +-
 pkgs/top-level/python-packages.nix            | 3930 ++++++++++++-----
 87 files changed, 3174 insertions(+), 1156 deletions(-)

[nixlore: this patch is 329734 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/office/paperwork/backend.nix b/pkgs/applications/office/paperwork/backend.nix
diff --git a/pkgs/development/compilers/jsonnet/default.nix b/pkgs/development/compilers/jsonnet/default.nix
diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
diff --git a/pkgs/development/libraries/kmsxx/default.nix b/pkgs/development/libraries/kmsxx/default.nix
diff --git a/pkgs/development/libraries/libxslt/default.nix b/pkgs/development/libraries/libxslt/default.nix
diff --git a/pkgs/development/python-modules/arelle/default.nix b/pkgs/development/python-modules/arelle/default.nix
diff --git a/pkgs/development/python-modules/asn1ate/default.nix b/pkgs/development/python-modules/asn1ate/default.nix
diff --git a/pkgs/development/python-modules/augeas/default.nix b/pkgs/development/python-modules/augeas/default.nix
diff --git a/pkgs/development/python-modules/blockdiag/default.nix b/pkgs/development/python-modules/blockdiag/default.nix
diff --git a/pkgs/development/python-modules/bottleneck/default.nix b/pkgs/development/python-modules/bottleneck/default.nix
diff --git a/pkgs/development/python-modules/cgroup-utils/default.nix b/pkgs/development/python-modules/cgroup-utils/default.nix
diff --git a/pkgs/development/python-modules/construct/default.nix b/pkgs/development/python-modules/construct/default.nix
diff --git a/pkgs/development/python-modules/cymem/default.nix b/pkgs/development/python-modules/cymem/default.nix
diff --git a/pkgs/development/python-modules/django-hijack/default.nix b/pkgs/development/python-modules/django-hijack/default.nix
diff --git a/pkgs/development/python-modules/dkimpy/default.nix b/pkgs/development/python-modules/dkimpy/default.nix
diff --git a/pkgs/development/python-modules/fastimport/default.nix b/pkgs/development/python-modules/fastimport/default.nix
diff --git a/pkgs/development/python-modules/first/default.nix b/pkgs/development/python-modules/first/default.nix
diff --git a/pkgs/development/python-modules/geopandas/default.nix b/pkgs/development/python-modules/geopandas/default.nix
diff --git a/pkgs/development/python-modules/gevent/default.nix b/pkgs/development/python-modules/gevent/default.nix
diff --git a/pkgs/development/python-modules/gflags/default.nix b/pkgs/development/python-modules/gflags/default.nix
diff --git a/pkgs/development/python-modules/graph-tool/2.x.x.nix b/pkgs/development/python-modules/graph-tool/2.x.x.nix
diff --git a/pkgs/development/python-modules/hmmlearn/default.nix b/pkgs/development/python-modules/hmmlearn/default.nix
diff --git a/pkgs/development/python-modules/hyperlink/default.nix b/pkgs/development/python-modules/hyperlink/default.nix
diff --git a/pkgs/development/python-modules/keystoneclient/default.nix b/pkgs/development/python-modules/keystoneclient/default.nix
diff --git a/pkgs/development/python-modules/keyutils/default.nix b/pkgs/development/python-modules/keyutils/default.nix
diff --git a/pkgs/development/python-modules/libgpuarray/default.nix b/pkgs/development/python-modules/libgpuarray/default.nix
diff --git a/pkgs/development/python-modules/llfuse/default.nix b/pkgs/development/python-modules/llfuse/default.nix
diff --git a/pkgs/development/python-modules/murmurhash/default.nix b/pkgs/development/python-modules/murmurhash/default.nix
diff --git a/pkgs/development/python-modules/nilearn/default.nix b/pkgs/development/python-modules/nilearn/default.nix
diff --git a/pkgs/development/python-modules/nwdiag/default.nix b/pkgs/development/python-modules/nwdiag/default.nix
diff --git a/pkgs/development/python-modules/path.py/default.nix b/pkgs/development/python-modules/path.py/default.nix
diff --git a/pkgs/development/python-modules/pip-tools/default.nix b/pkgs/development/python-modules/pip-tools/default.nix
diff --git a/pkgs/development/python-modules/powerline/default.nix b/pkgs/development/python-modules/powerline/default.nix
diff --git a/pkgs/development/python-modules/protobuf/default.nix b/pkgs/development/python-modules/protobuf/default.nix
diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
diff --git a/pkgs/development/python-modules/pyGithub/default.nix b/pkgs/development/python-modules/pyGithub/default.nix
diff --git a/pkgs/development/python-modules/pybfd/default.nix b/pkgs/development/python-modules/pybfd/default.nix
diff --git a/pkgs/development/python-modules/pycangjie/default.nix b/pkgs/development/python-modules/pycangjie/default.nix
diff --git a/pkgs/development/python-modules/pychromecast/default.nix b/pkgs/development/python-modules/pychromecast/default.nix
diff --git a/pkgs/development/python-modules/pycrypto/default.nix b/pkgs/development/python-modules/pycrypto/default.nix
diff --git a/pkgs/development/python-modules/pycuda/compyte.nix b/pkgs/development/python-modules/pycuda/compyte.nix
diff --git a/pkgs/development/python-modules/pyev/default.nix b/pkgs/development/python-modules/pyev/default.nix
diff --git a/pkgs/development/python-modules/pyftgl/default.nix b/pkgs/development/python-modules/pyftgl/default.nix
diff --git a/pkgs/development/python-modules/pygame/git.nix b/pkgs/development/python-modules/pygame/git.nix
diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
diff --git a/pkgs/development/python-modules/pygobject/default.nix b/pkgs/development/python-modules/pygobject/default.nix
diff --git a/pkgs/development/python-modules/pygtk/default.nix b/pkgs/development/python-modules/pygtk/default.nix
diff --git a/pkgs/development/python-modules/pygtksourceview/default.nix b/pkgs/development/python-modules/pygtksourceview/default.nix
diff --git a/pkgs/development/python-modules/pyocr/default.nix b/pkgs/development/python-modules/pyocr/default.nix
diff --git a/pkgs/development/python-modules/pyqt/4.x.nix b/pkgs/development/python-modules/pyqt/4.x.nix
diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
diff --git a/pkgs/development/python-modules/pyro/default.nix b/pkgs/development/python-modules/pyro/default.nix
diff --git a/pkgs/development/python-modules/pysc2/default.nix b/pkgs/development/python-modules/pysc2/default.nix
diff --git a/pkgs/development/python-modules/pyslurm/default.nix b/pkgs/development/python-modules/pyslurm/default.nix
diff --git a/pkgs/development/python-modules/pysoundfile/default.nix b/pkgs/development/python-modules/pysoundfile/default.nix
diff --git a/pkgs/development/python-modules/pytest-expect/default.nix b/pkgs/development/python-modules/pytest-expect/default.nix
diff --git a/pkgs/development/python-modules/pytest/2_7.nix b/pkgs/development/python-modules/pytest/2_7.nix
diff --git a/pkgs/development/python-modules/pytest/2_8.nix b/pkgs/development/python-modules/pytest/2_8.nix
diff --git a/pkgs/development/python-modules/pytest/2_9.nix b/pkgs/development/python-modules/pytest/2_9.nix
diff --git a/pkgs/development/python-modules/python-fuse/default.nix b/pkgs/development/python-modules/python-fuse/default.nix
diff --git a/pkgs/development/python-modules/python-utils/default.nix b/pkgs/development/python-modules/python-utils/default.nix
diff --git a/pkgs/development/python-modules/python_fedora/default.nix b/pkgs/development/python-modules/python_fedora/default.nix
diff --git a/pkgs/development/python-modules/pywbem/default.nix b/pkgs/development/python-modules/pywbem/default.nix
diff --git a/pkgs/development/python-modules/rackspace-novaclient/default.nix b/pkgs/development/python-modules/rackspace-novaclient/default.nix
diff --git a/pkgs/development/python-modules/raven/default.nix b/pkgs/development/python-modules/raven/default.nix
diff --git a/pkgs/development/python-modules/recursive-pth-loader/default.nix b/pkgs/development/python-modules/recursive-pth-loader/default.nix
diff --git a/pkgs/development/python-modules/robomachine/default.nix b/pkgs/development/python-modules/robomachine/default.nix
diff --git a/pkgs/development/python-modules/robotframework-ride/default.nix b/pkgs/development/python-modules/robotframework-ride/default.nix
diff --git a/pkgs/development/python-modules/robotframework/default.nix b/pkgs/development/python-modules/robotframework/default.nix
diff --git a/pkgs/development/python-modules/scapy/default.nix b/pkgs/development/python-modules/scapy/default.nix
diff --git a/pkgs/development/python-modules/selenium/default.nix b/pkgs/development/python-modules/selenium/default.nix
diff --git a/pkgs/development/python-modules/seqdiag/default.nix b/pkgs/development/python-modules/seqdiag/default.nix
diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
diff --git a/pkgs/development/python-modules/sphfile/default.nix b/pkgs/development/python-modules/sphfile/default.nix
diff --git a/pkgs/development/python-modules/spotipy/default.nix b/pkgs/development/python-modules/spotipy/default.nix
diff --git a/pkgs/development/python-modules/sybase/default.nix b/pkgs/development/python-modules/sybase/default.nix
diff --git a/pkgs/development/python-modules/systemd/default.nix b/pkgs/development/python-modules/systemd/default.nix
diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
diff --git a/pkgs/development/python-modules/thinc/default.nix b/pkgs/development/python-modules/thinc/default.nix
diff --git a/pkgs/development/python-modules/u-msgpack-python/default.nix b/pkgs/development/python-modules/u-msgpack-python/default.nix
diff --git a/pkgs/development/python-modules/umemcache/default.nix b/pkgs/development/python-modules/umemcache/default.nix
diff --git a/pkgs/development/python-modules/uritools/default.nix b/pkgs/development/python-modules/uritools/default.nix
diff --git a/pkgs/development/python-modules/usbtmc/default.nix b/pkgs/development/python-modules/usbtmc/default.nix
diff --git a/pkgs/development/python-modules/waitress-django/default.nix b/pkgs/development/python-modules/waitress-django/default.nix
diff --git a/pkgs/development/python-modules/webencodings/default.nix b/pkgs/development/python-modules/webencodings/default.nix
diff --git a/pkgs/development/python-modules/wxPython/3.0.nix b/pkgs/development/python-modules/wxPython/3.0.nix
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f3281e4c803d20e450abaf495c0af5ab0d2b5700.patch
