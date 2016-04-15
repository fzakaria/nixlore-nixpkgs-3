From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Hdf5
Date: Fri, 15 Apr 2016 20:06:44 +0000
Message-ID: <14622.c210620589@nixpkgs.nixlore.dev>
In-Reply-To: <14622@nixpkgs.nixlore.dev>
References: <14622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14622#issuecomment-210620589
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for some reasons, cmake is finding hdf5 by its module "FindHDF5.cmake" and not "hdf5-config.cmake" provided by the package hdf5-cpp.

With this CMakeLists.txt, cmake does not complain:

``` cmake
cmake_minimum_required(VERSION 3.4)
project(HDF5CPP)
find_package(HDF5 COMPONENTS CXX NO_MODULE)
```
